#!/bin/bash
M=android/app/src/main/AndroidManifest.xml
S=android/app/src/main/res/values/styles.xml
sed -i 's|</manifest>|    <uses-permission android:name="android.permission.CAMERA" />\n    <uses-permission android:name="android.permission.VIBRATE" />\n</manifest>|' $M
sed -i 's|<item name="windowNoTitle">true</item>|<item name="windowNoTitle">true</item><item name="android:windowFullscreen">true</item><item name="android:windowLayoutInDisplayCutoutMode">shortEdges</item><item name="android:windowBackground">@android:color/black</item><item name="android:statusBarColor">#07060D</item><item name="android:navigationBarColor">#07060D</item>|' $S
