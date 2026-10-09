From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidenv: keep old tools references in 'latest' around
Date: Fri, 09 Oct 2026 16:39:54 +0000
Message-ID: <572177.patch.d206ccbcf9b8@nixpkgs.nixlore.dev>
In-Reply-To: <572177@nixpkgs.nixlore.dev>
References: <572177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572177/commits/d206ccbcf9b8c3568af946e71b55cc2957940a8a
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tools got aged out, but some people still rely on it. Fix that, and
update cmdline-tools.nix while we're at it to avoid androidenv
attempting to download things in the sandbox.
---
 .../mobile/androidenv/cmdline-tools.nix       |   23 +-
 pkgs/development/mobile/androidenv/repo.json  | 2045 +++++++++++------
 pkgs/development/mobile/androidenv/update.rb  |   42 +-
 3 files changed, 1435 insertions(+), 675 deletions(-)

diff --git a/pkgs/development/mobile/androidenv/cmdline-tools.nix b/pkgs/development/mobile/androidenv/cmdline-tools.nix
index 77c064ac4f59..12aa03e65cd5 100644
--- a/pkgs/development/mobile/androidenv/cmdline-tools.nix
+++ b/pkgs/development/mobile/androidenv/cmdline-tools.nix
@@ -39,10 +39,25 @@ deployAndroidPackage {
       fi
     done
 
-    # Wrap sdkmanager script
-    wrapProgram "$ANDROID_HOME/${package.path}/bin/sdkmanager" \
-      --prefix PATH : ${lib.makeBinPath [ pkgs.jdk17 ]} \
-      --add-flags "--sdk_root=$ANDROID_HOME"
+    cmdlineTools="$ANDROID_HOME/${package.path}"
+    if [ -f "$cmdlineTools/lib/sdkmanager-classpath.jar" ]; then
+      # Wrap sdkmanager script
+      wrapProgram "$cmdlineTools/bin/sdkmanager" \
+        --prefix PATH : ${lib.makeBinPath [ pkgs.jdk17 ]} \
+        --add-flags "--sdk_root=$ANDROID_HOME"
+    else
+      # Since cmdline-tools 23.0, sdkmanager is a shim around the `android` launcher,
+      # which downloads an unpinned Android CLI into ~/.android at runtime.
+      # The Java SdkManagerCli is still shipped, so invoke it directly instead.
+      rm "$cmdlineTools/bin/sdkmanager"
+      makeWrapper ${pkgs.jdk17}/bin/java "$cmdlineTools/bin/sdkmanager" \
+        --prefix PATH : ${lib.makeBinPath [ pkgs.jdk17 ]} \
+        --add-flags "-Dcom.android.sdkmanager.toolsdir=$cmdlineTools" \
+        --add-flags '$JAVA_OPTS $SDKMANAGER_OPTS' \
+        --add-flags "-classpath $cmdlineTools/lib/sdklib/tools.sdklib.jar:$cmdlineTools/lib/avdmanager-classpath.jar" \
+        --add-flags "com.android.sdklib.tool.sdkmanager.SdkManagerCli" \
+        --add-flags "--sdk_root=$ANDROID_HOME"
+    fi
 
     # Patch all script shebangs
     patchShebangs "$ANDROID_HOME/${package.path}/bin"
diff --git a/pkgs/development/mobile/androidenv/repo.json b/pkgs/development/mobile/androidenv/repo.json
index 8d4a2e9db8fe..8e973859cd44 100644
--- a/pkgs/development/mobile/androidenv/repo.json
+++ b/pkgs/development/mobile/androidenv/repo.json
@@ -12,7 +12,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-10",
@@ -66,7 +66,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-11",
@@ -113,7 +113,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-12",
@@ -165,7 +165,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-12",
@@ -203,7 +203,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-13",
@@ -255,7 +255,7 @@
           }
         ],
         "displayName": "Google TV Addon",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-googletv-license",
         "name": "google_tv_addon",
         "path": "add-ons/addon-google_tv_addon-google-13",
@@ -293,7 +293,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-14",
@@ -347,7 +347,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-15",
@@ -408,7 +408,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-16",
@@ -469,7 +469,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-17",
@@ -530,7 +530,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-18",
@@ -591,7 +591,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-19",
@@ -652,7 +652,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-21",
@@ -713,7 +713,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-22",
@@ -775,7 +775,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-24",
@@ -836,7 +836,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-25",
@@ -897,7 +897,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-3",
@@ -944,7 +944,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-4",
@@ -991,7 +991,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-5",
@@ -1038,7 +1038,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-6",
@@ -1085,7 +1085,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-7",
@@ -1132,7 +1132,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-8",
@@ -1179,7 +1179,7 @@
           }
         ],
         "displayName": "Google APIs",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "google_apis",
         "path": "add-ons/addon-google_apis-google-9",
@@ -1227,7 +1227,7 @@
         }
       ],
       "displayName": "Android Support Repository",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-android-m2repository",
       "path": "extras/android/m2repository",
@@ -1258,7 +1258,7 @@
         }
       ],
       "displayName": "Android Emulator hypervisor driver (installer)",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-Android_Emulator_Hypervisor_Driver",
       "path": "extras/google/Android_Emulator_Hypervisor_Driver",
@@ -1289,7 +1289,7 @@
         }
       ],
       "displayName": "Google AdMob Ads SDK",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-admob_ads_sdk",
       "path": "extras/google/admob_ads_sdk",
@@ -1318,7 +1318,7 @@
         }
       ],
       "displayName": "Google Analytics App Tracking SDK",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-analytics_sdk_v2",
       "path": "extras/google/analytics_sdk_v2",
@@ -1368,7 +1368,7 @@
         }
       ],
       "displayName": "Android Auto Desktop Head Unit Emulator",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-auto",
       "path": "extras/google/auto",
@@ -1394,7 +1394,7 @@
         }
       ],
       "displayName": "Google Cloud Messaging for Android Library",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-gcm",
       "path": "extras/google/gcm",
@@ -1423,7 +1423,7 @@
         }
       ],
       "displayName": "Google Play services",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services",
       "path": "extras/google/google_play_services",
@@ -1452,7 +1452,7 @@
         }
       ],
       "displayName": "Google Play services for Froyo",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-google_play_services_froyo",
       "path": "extras/google/google_play_services_froyo",
@@ -1481,7 +1481,7 @@
         }
       ],
       "displayName": "Google Play Instant Development SDK (Deprecated)",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-instantapps",
       "path": "extras/google/instantapps",
@@ -1512,7 +1512,7 @@
         }
       ],
       "displayName": "Google Repository",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-m2repository",
       "path": "extras/google/m2repository",
@@ -1541,7 +1541,7 @@
         }
       ],
       "displayName": "Google Play APK Expansion library",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-market_apk_expansion",
       "path": "extras/google/market_apk_expansion",
@@ -1570,7 +1570,7 @@
         }
       ],
       "displayName": "Google Play Licensing Library",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-market_licensing",
       "path": "extras/google/market_licensing",
@@ -1599,7 +1599,7 @@
         }
       ],
       "displayName": "Android Auto API Simulators",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-simulators",
       "path": "extras/google/simulators",
@@ -1628,7 +1628,7 @@
         }
       ],
       "displayName": "Google USB Driver",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-usb_driver",
       "path": "extras/google/usb_driver",
@@ -1657,7 +1657,7 @@
         }
       ],
       "displayName": "Google Web Driver",
-      "last-available-day": 20676,
+      "last-available-day": 20735,
       "license": "android-sdk-license",
       "name": "extras-google-webdriver",
       "path": "extras/google/webdriver",
@@ -1690,7 +1690,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-10-default-armeabi-v7a",
           "path": "system-images/android-10/default/armeabi-v7a",
@@ -1722,7 +1722,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-10-default-x86",
           "path": "system-images/android-10/default/x86",
@@ -1756,7 +1756,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-armeabi-v7a",
           "path": "system-images/android-10/google_apis/armeabi-v7a",
@@ -1792,7 +1792,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-10-google_apis-x86",
           "path": "system-images/android-10/google_apis/x86",
@@ -1832,7 +1832,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-14-default-armeabi-v7a",
           "path": "system-images/android-14/default/armeabi-v7a",
@@ -1868,7 +1868,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-15-default-armeabi-v7a",
           "path": "system-images/android-15/default/armeabi-v7a",
@@ -1900,7 +1900,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-15-default-x86",
           "path": "system-images/android-15/default/x86",
@@ -1934,7 +1934,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-armeabi-v7a",
           "path": "system-images/android-15/google_apis/armeabi-v7a",
@@ -1970,7 +1970,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-15-google_apis-x86",
           "path": "system-images/android-15/google_apis/x86",
@@ -2010,7 +2010,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-16-default-armeabi-v7a",
           "path": "system-images/android-16/default/armeabi-v7a",
@@ -2042,7 +2042,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "mips-android-sysimage-license",
           "name": "system-image-16-default-mips",
           "path": "system-images/android-16/default/mips",
@@ -2074,7 +2074,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-16-default-x86",
           "path": "system-images/android-16/default/x86",
@@ -2108,7 +2108,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-armeabi-v7a",
           "path": "system-images/android-16/google_apis/armeabi-v7a",
@@ -2144,7 +2144,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-16-google_apis-x86",
           "path": "system-images/android-16/google_apis/x86",
@@ -2184,7 +2184,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-17-default-armeabi-v7a",
           "path": "system-images/android-17/default/armeabi-v7a",
@@ -2216,7 +2216,7 @@
             }
           ],
           "displayName": "MIPS System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "mips-android-sysimage-license",
           "name": "system-image-17-default-mips",
           "path": "system-images/android-17/default/mips",
@@ -2248,7 +2248,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-17-default-x86",
           "path": "system-images/android-17/default/x86",
@@ -2286,7 +2286,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-armeabi-v7a",
           "path": "system-images/android-17/google_apis/armeabi-v7a",
@@ -2322,7 +2322,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-17-google_apis-x86",
           "path": "system-images/android-17/google_apis/x86",
@@ -2362,7 +2362,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-18-default-armeabi-v7a",
           "path": "system-images/android-18/default/armeabi-v7a",
@@ -2394,7 +2394,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-18-default-x86",
           "path": "system-images/android-18/default/x86",
@@ -2428,7 +2428,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-armeabi-v7a",
           "path": "system-images/android-18/google_apis/armeabi-v7a",
@@ -2464,7 +2464,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-18-google_apis-x86",
           "path": "system-images/android-18/google_apis/x86",
@@ -2504,7 +2504,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-19-default-armeabi-v7a",
           "path": "system-images/android-19/default/armeabi-v7a",
@@ -2536,7 +2536,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-19-default-x86",
           "path": "system-images/android-19/default/x86",
@@ -2570,7 +2570,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-armeabi-v7a",
           "path": "system-images/android-19/google_apis/armeabi-v7a",
@@ -2606,7 +2606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-19-google_apis-x86",
           "path": "system-images/android-19/google_apis/x86",
@@ -2646,7 +2646,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-armeabi-v7a",
           "path": "system-images/android-21/android-tv/armeabi-v7a",
@@ -2678,7 +2678,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-android-tv-x86",
           "path": "system-images/android-21/android-tv/x86",
@@ -2712,7 +2712,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-default-arm64-v8a",
           "path": "system-images/android-21/default/arm64-v8a",
@@ -2744,7 +2744,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-default-armeabi-v7a",
           "path": "system-images/android-21/default/armeabi-v7a",
@@ -2776,7 +2776,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86",
           "path": "system-images/android-21/default/x86",
@@ -2808,7 +2808,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-default-x86_64",
           "path": "system-images/android-21/default/x86_64",
@@ -2842,7 +2842,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-arm64-v8a",
           "path": "system-images/android-21/google_apis/arm64-v8a",
@@ -2878,7 +2878,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-armeabi-v7a",
           "path": "system-images/android-21/google_apis/armeabi-v7a",
@@ -2914,7 +2914,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86",
           "path": "system-images/android-21/google_apis/x86",
@@ -2950,7 +2950,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-21-google_apis-x86_64",
           "path": "system-images/android-21/google_apis/x86_64",
@@ -2990,7 +2990,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-android-tv-x86",
           "path": "system-images/android-22/android-tv/x86",
@@ -3024,7 +3024,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-default-arm64-v8a",
           "path": "system-images/android-22/default/arm64-v8a",
@@ -3056,7 +3056,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-default-armeabi-v7a",
           "path": "system-images/android-22/default/armeabi-v7a",
@@ -3088,7 +3088,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86",
           "path": "system-images/android-22/default/x86",
@@ -3120,7 +3120,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-default-x86_64",
           "path": "system-images/android-22/default/x86_64",
@@ -3154,7 +3154,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-arm64-v8a",
           "path": "system-images/android-22/google_apis/arm64-v8a",
@@ -3190,7 +3190,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-armeabi-v7a",
           "path": "system-images/android-22/google_apis/armeabi-v7a",
@@ -3226,7 +3226,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86",
           "path": "system-images/android-22/google_apis/x86",
@@ -3262,7 +3262,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-22-google_apis-x86_64",
           "path": "system-images/android-22/google_apis/x86_64",
@@ -3302,7 +3302,7 @@
             }
           ],
           "displayName": "Android TV ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-armeabi-v7a",
           "path": "system-images/android-23/android-tv/armeabi-v7a",
@@ -3334,7 +3334,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-android-tv-x86",
           "path": "system-images/android-23/android-tv/x86",
@@ -3368,7 +3368,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-default-arm64-v8a",
           "path": "system-images/android-23/default/arm64-v8a",
@@ -3400,7 +3400,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-default-armeabi-v7a",
           "path": "system-images/android-23/default/armeabi-v7a",
@@ -3432,7 +3432,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86",
           "path": "system-images/android-23/default/x86",
@@ -3464,7 +3464,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-default-x86_64",
           "path": "system-images/android-23/default/x86_64",
@@ -3498,7 +3498,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-arm64-v8a",
           "path": "system-images/android-23/google_apis/arm64-v8a",
@@ -3534,7 +3534,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-armeabi-v7a",
           "path": "system-images/android-23/google_apis/armeabi-v7a",
@@ -3570,7 +3570,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86",
           "path": "system-images/android-23/google_apis/x86",
@@ -3606,7 +3606,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-23-google_apis-x86_64",
           "path": "system-images/android-23/google_apis/x86_64",
@@ -3646,7 +3646,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-android-tv-x86",
           "path": "system-images/android-24/android-tv/x86",
@@ -3680,7 +3680,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-default-arm64-v8a",
           "path": "system-images/android-24/default/arm64-v8a",
@@ -3712,7 +3712,7 @@
             }
           ],
           "displayName": "ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-default-armeabi-v7a",
           "path": "system-images/android-24/default/armeabi-v7a",
@@ -3744,7 +3744,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86",
           "path": "system-images/android-24/default/x86",
@@ -3776,7 +3776,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-default-x86_64",
           "path": "system-images/android-24/default/x86_64",
@@ -3810,7 +3810,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-arm64-v8a",
           "path": "system-images/android-24/google_apis/arm64-v8a",
@@ -3846,7 +3846,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86",
           "path": "system-images/android-24/google_apis/x86",
@@ -3882,7 +3882,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis-x86_64",
           "path": "system-images/android-24/google_apis/x86_64",
@@ -3920,7 +3920,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-24-google_apis_playstore-x86",
           "path": "system-images/android-24/google_apis_playstore/x86",
@@ -3960,7 +3960,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-android-tv-x86",
           "path": "system-images/android-25/android-tv/x86",
@@ -3994,7 +3994,7 @@
             }
           ],
           "displayName": "Android Wear ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-armeabi-v7a",
           "path": "system-images/android-25/android-wear/armeabi-v7a",
@@ -4026,7 +4026,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-android-wear-x86",
           "path": "system-images/android-25/android-wear/x86",
@@ -4060,7 +4060,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-default-arm64-v8a",
           "path": "system-images/android-25/default/arm64-v8a",
@@ -4092,7 +4092,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86",
           "path": "system-images/android-25/default/x86",
@@ -4124,7 +4124,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-default-x86_64",
           "path": "system-images/android-25/default/x86_64",
@@ -4158,7 +4158,7 @@
             }
           ],
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-arm64-v8a",
           "path": "system-images/android-25/google_apis/arm64-v8a",
@@ -4194,7 +4194,7 @@
             }
           ],
           "displayName": "Google APIs ARM EABI v7a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-armeabi-v7a",
           "path": "system-images/android-25/google_apis/armeabi-v7a",
@@ -4230,7 +4230,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86",
           "path": "system-images/android-25/google_apis/x86",
@@ -4266,7 +4266,7 @@
             }
           ],
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis-x86_64",
           "path": "system-images/android-25/google_apis/x86_64",
@@ -4304,7 +4304,7 @@
             }
           ],
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-25-google_apis_playstore-x86",
           "path": "system-images/android-25/google_apis_playstore/x86",
@@ -4356,7 +4356,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-android-tv-x86",
           "path": "system-images/android-26/android-tv/x86",
@@ -4390,7 +4390,7 @@
             }
           ],
           "displayName": "Android Wear Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-26-android-wear-x86",
           "path": "system-images/android-26/android-wear/x86",
@@ -4436,7 +4436,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-26-default-arm64-v8a",
           "path": "system-images/android-26/default/arm64-v8a",
@@ -4468,7 +4468,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86",
           "path": "system-images/android-26/default/x86",
@@ -4500,7 +4500,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-26-default-x86_64",
           "path": "system-images/android-26/default/x86_64",
@@ -4546,7 +4546,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-arm64-v8a",
           "path": "system-images/android-26/google_apis/arm64-v8a",
@@ -4594,7 +4594,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86",
           "path": "system-images/android-26/google_apis/x86",
@@ -4642,7 +4642,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-26-google_apis-x86_64",
           "path": "system-images/android-26/google_apis/x86_64",
@@ -4692,7 +4692,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-26-google_apis_playstore-x86",
           "path": "system-images/android-26/google_apis_playstore/x86",
@@ -4732,7 +4732,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-27-android-tv-x86",
           "path": "system-images/android-27/android-tv/x86",
@@ -4778,7 +4778,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-27-default-arm64-v8a",
           "path": "system-images/android-27/default/arm64-v8a",
@@ -4810,7 +4810,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86",
           "path": "system-images/android-27/default/x86",
@@ -4842,7 +4842,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-27-default-x86_64",
           "path": "system-images/android-27/default/x86_64",
@@ -4888,7 +4888,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-arm64-v8a",
           "path": "system-images/android-27/google_apis/arm64-v8a",
@@ -4936,7 +4936,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis-x86",
           "path": "system-images/android-27/google_apis/x86",
@@ -4986,7 +4986,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-27-google_apis_playstore-x86",
           "path": "system-images/android-27/google_apis_playstore/x86",
@@ -5038,7 +5038,7 @@
             }
           },
           "displayName": "Automotive Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-28-android-automotive-playstore-x86",
           "path": "system-images/android-28/android-automotive-playstore/x86",
@@ -5076,7 +5076,7 @@
             }
           ],
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-android-tv-x86",
           "path": "system-images/android-28/android-tv/x86",
@@ -5110,7 +5110,7 @@
             }
           ],
           "displayName": "Wear OS Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-28-android-wear-x86",
           "path": "system-images/android-28/android-wear/x86",
@@ -5156,7 +5156,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-28-default-arm64-v8a",
           "path": "system-images/android-28/default/arm64-v8a",
@@ -5188,7 +5188,7 @@
             }
           ],
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86",
           "path": "system-images/android-28/default/x86",
@@ -5220,7 +5220,7 @@
             }
           ],
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-28-default-x86_64",
           "path": "system-images/android-28/default/x86_64",
@@ -5266,7 +5266,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-arm64-v8a",
           "path": "system-images/android-28/google_apis/arm64-v8a",
@@ -5314,7 +5314,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis-x86",
           "path": "system-images/android-28/google_apis/x86",
@@ -5362,7 +5362,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis-x86_64",
           "path": "system-images/android-28/google_apis/x86_64",
@@ -5412,7 +5412,7 @@
             }
           },
           "displayName": "Google ARM64-V8a Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-28-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-28/google_apis_playstore/arm64-v8a",
@@ -5460,7 +5460,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86",
           "path": "system-images/android-28/google_apis_playstore/x86",
@@ -5508,7 +5508,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-28-google_apis_playstore-x86_64",
           "path": "system-images/android-28/google_apis_playstore/x86_64",
@@ -5560,7 +5560,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-android-automotive-playstore-x86",
           "path": "system-images/android-29/android-automotive-playstore/x86",
@@ -5610,7 +5610,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-29-android-tv-x86",
           "path": "system-images/android-29/android-tv/x86",
@@ -5644,7 +5644,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-default-arm64-v8a",
           "path": "system-images/android-29/default/arm64-v8a",
@@ -5702,7 +5702,7 @@
             }
           },
           "displayName": "Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86",
           "path": "system-images/android-29/default/x86",
@@ -5760,7 +5760,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-default-x86_64",
           "path": "system-images/android-29/default/x86_64",
@@ -5806,7 +5806,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis-arm64-v8a",
           "path": "system-images/android-29/google_apis/arm64-v8a",
@@ -5854,7 +5854,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86",
           "path": "system-images/android-29/google_apis/x86",
@@ -5902,7 +5902,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis-x86_64",
           "path": "system-images/android-29/google_apis/x86_64",
@@ -5952,7 +5952,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-29-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-29/google_apis_playstore/arm64-v8a",
@@ -6014,7 +6014,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86",
           "path": "system-images/android-29/google_apis_playstore/x86",
@@ -6076,7 +6076,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-29-google_apis_playstore-x86_64",
           "path": "system-images/android-29/google_apis_playstore/x86_64",
@@ -6128,7 +6128,7 @@
             }
           },
           "displayName": "Automotive with Play Store Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-android-automotive-playstore-x86_64",
           "path": "system-images/android-30/android-automotive-playstore/x86_64",
@@ -6178,7 +6178,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-30-android-tv-x86",
           "path": "system-images/android-30/android-tv/x86",
@@ -6212,7 +6212,7 @@
             }
           ],
           "displayName": "Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-arm64-v8a",
           "path": "system-images/android-30/android-wear/arm64-v8a",
@@ -6244,7 +6244,7 @@
             }
           ],
           "displayName": "Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-x86",
           "path": "system-images/android-30/android-wear/x86",
@@ -6278,7 +6278,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-arm64-v8a",
           "path": "system-images/android-30/android-wear-cn/arm64-v8a",
@@ -6310,7 +6310,7 @@
             }
           ],
           "displayName": "China version of Wear OS 3 Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-android-wear-cn-x86",
           "path": "system-images/android-30/android-wear-cn/x86",
@@ -6344,7 +6344,7 @@
             }
           ],
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-default-arm64-v8a",
           "path": "system-images/android-30/default/arm64-v8a",
@@ -6388,7 +6388,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-default-x86_64",
           "path": "system-images/android-30/default/x86_64",
@@ -6434,7 +6434,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis-arm64-v8a",
           "path": "system-images/android-30/google_apis/arm64-v8a",
@@ -6482,7 +6482,7 @@
             }
           },
           "displayName": "Google APIs Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86",
           "path": "system-images/android-30/google_apis/x86",
@@ -6530,7 +6530,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis-x86_64",
           "path": "system-images/android-30/google_apis/x86_64",
@@ -6587,7 +6587,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-30/google_apis_playstore/arm64-v8a",
@@ -6649,7 +6649,7 @@
             }
           },
           "displayName": "Google Play Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-30-google_apis_playstore-x86",
           "path": "system-images/android-30/google_apis_playstore/x86",
@@ -6711,7 +6711,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-30-google_apis_playstore-x86_64",
           "path": "system-images/android-30/google_apis_playstore/x86_64",
@@ -6763,7 +6763,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-arm64-v8a",
           "path": "system-images/android-31/android-tv/arm64-v8a",
@@ -6807,7 +6807,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-31-android-tv-x86",
           "path": "system-images/android-31/android-tv/x86",
@@ -6853,7 +6853,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-31-default-arm64-v8a",
           "path": "system-images/android-31/default/arm64-v8a",
@@ -6897,7 +6897,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-31-default-x86_64",
           "path": "system-images/android-31/default/x86_64",
@@ -6943,7 +6943,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis-arm64-v8a",
           "path": "system-images/android-31/google_apis/arm64-v8a",
@@ -6991,7 +6991,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-31-google_apis-x86_64",
           "path": "system-images/android-31/google_apis/x86_64",
@@ -7048,7 +7048,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-31/google_apis_playstore/arm64-v8a",
@@ -7096,7 +7096,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-31-google_apis_playstore-x86_64",
           "path": "system-images/android-31/google_apis_playstore/x86_64",
@@ -7148,7 +7148,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-32/android-automotive-playstore/arm64-v8a",
@@ -7201,7 +7201,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-android-automotive-playstore-x86_64",
           "path": "system-images/android-32/android-automotive-playstore/x86_64",
@@ -7256,7 +7256,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-32-default-arm64-v8a",
           "path": "system-images/android-32/default/arm64-v8a",
@@ -7300,7 +7300,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-32-default-x86_64",
           "path": "system-images/android-32/default/x86_64",
@@ -7346,7 +7346,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis-arm64-v8a",
           "path": "system-images/android-32/google_apis/arm64-v8a",
@@ -7394,7 +7394,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis-x86_64",
           "path": "system-images/android-32/google_apis/x86_64",
@@ -7451,7 +7451,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-32-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-32/google_apis_playstore/arm64-v8a",
@@ -7513,7 +7513,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-32-google_apis_playstore-x86_64",
           "path": "system-images/android-32/google_apis_playstore/x86_64",
@@ -7565,7 +7565,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-arm64-v8a",
           "path": "system-images/android-33/android-automotive/arm64-v8a",
@@ -7618,7 +7618,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-android-automotive-x86_64",
           "path": "system-images/android-33/android-automotive/x86_64",
@@ -7673,7 +7673,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-arm64-v8a",
           "path": "system-images/android-33/android-tv/arm64-v8a",
@@ -7717,7 +7717,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-android-tv-x86",
           "path": "system-images/android-33/android-tv/x86",
@@ -7751,7 +7751,7 @@
             }
           ],
           "displayName": "Wear OS 4 ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-arm64-v8a",
           "path": "system-images/android-33/android-wear/arm64-v8a",
@@ -7783,7 +7783,7 @@
             }
           ],
           "displayName": "Wear OS 4 Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-android-wear-x86_64",
           "path": "system-images/android-33/android-wear/x86_64",
@@ -7829,7 +7829,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-default-arm64-v8a",
           "path": "system-images/android-33/default/arm64-v8a",
@@ -7873,7 +7873,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-default-x86_64",
           "path": "system-images/android-33/default/x86_64",
@@ -7919,7 +7919,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis-arm64-v8a",
           "path": "system-images/android-33/google_apis/arm64-v8a",
@@ -7967,7 +7967,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis-x86_64",
           "path": "system-images/android-33/google_apis/x86_64",
@@ -8017,7 +8017,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33/google_apis_playstore/arm64-v8a",
@@ -8065,7 +8065,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-33-google_apis_playstore-x86_64",
           "path": "system-images/android-33/google_apis_playstore/x86_64",
@@ -8131,7 +8131,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-33x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-33-ext4/google_apis_playstore/arm64-v8a",
@@ -8180,7 +8180,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-33x-google_apis_playstore-x86_64",
           "path": "system-images/android-33-ext4/google_apis_playstore/x86_64",
@@ -8233,7 +8233,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-arm64-v8a",
           "path": "system-images/android-34/android-tv/arm64-v8a",
@@ -8278,7 +8278,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-android-tv-x86",
           "path": "system-images/android-34/android-tv/x86",
@@ -8313,7 +8313,7 @@
             }
           ],
           "displayName": "Wear OS 5 ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-arm64-v8a",
           "path": "system-images/android-34/android-wear/arm64-v8a",
@@ -8345,7 +8345,7 @@
             }
           ],
           "displayName": "Wear OS 5 Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-android-wear-x86_64",
           "path": "system-images/android-34/android-wear/x86_64",
@@ -8391,7 +8391,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-default-arm64-v8a",
           "path": "system-images/android-34/default/arm64-v8a",
@@ -8435,7 +8435,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-default-x86_64",
           "path": "system-images/android-34/default/x86_64",
@@ -8481,7 +8481,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis-arm64-v8a",
           "path": "system-images/android-34/google_apis/arm64-v8a",
@@ -8530,7 +8530,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis-x86_64",
           "path": "system-images/android-34/google_apis/x86_64",
@@ -8581,7 +8581,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34/google_apis_playstore/arm64-v8a",
@@ -8630,7 +8630,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34-google_apis_playstore-x86_64",
           "path": "system-images/android-34/google_apis_playstore/x86_64",
@@ -8683,7 +8683,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive/arm64-v8a",
@@ -8736,7 +8736,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-x86_64",
           "path": "system-images/android-34-ext9/android-automotive/x86_64",
@@ -8791,7 +8791,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-34-ext9/android-automotive-playstore/arm64-v8a",
@@ -8844,7 +8844,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34x-android-automotive-playstore-x86_64",
           "path": "system-images/android-34-ext9/android-automotive-playstore/x86_64",
@@ -8913,7 +8913,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-34x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-34-ext12/google_apis_playstore/arm64-v8a",
@@ -8962,7 +8962,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-34x-google_apis_playstore-x86_64",
           "path": "system-images/android-34-ext12/google_apis_playstore/x86_64",
@@ -9003,7 +9003,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-arm64-v8a",
           "path": "system-images/android-35/android-wear/arm64-v8a",
@@ -9035,7 +9035,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 - Preview Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-preview-license",
           "name": "system-image-35-android-wear-x86_64",
           "path": "system-images/android-35/android-wear/x86_64",
@@ -9081,7 +9081,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35-default-arm64-v8a",
           "path": "system-images/android-35/default/arm64-v8a",
@@ -9126,7 +9126,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35-default-x86_64",
           "path": "system-images/android-35/default/x86_64",
@@ -9173,7 +9173,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis-arm64-v8a",
           "path": "system-images/android-35/google_apis/arm64-v8a",
@@ -9222,7 +9222,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis-x86_64",
           "path": "system-images/android-35/google_apis/x86_64",
@@ -9273,7 +9273,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore/arm64-v8a",
@@ -9322,7 +9322,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore-x86_64",
           "path": "system-images/android-35/google_apis_playstore/x86_64",
@@ -9373,7 +9373,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_playstore_ps16k/arm64-v8a",
@@ -9426,7 +9426,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_playstore_ps16k/x86_64",
@@ -9481,7 +9481,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-35/google_apis_ps16k/arm64-v8a",
@@ -9534,7 +9534,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35-google_apis_ps16k-x86_64",
           "path": "system-images/android-35/google_apis_ps16k/x86_64",
@@ -9591,7 +9591,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs arm64-v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive/arm64-v8a",
@@ -9644,7 +9644,7 @@
             }
           },
           "displayName": "Android Automotive with Google APIs x86_64 System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-x86_64",
           "path": "system-images/android-35-ext15/android-automotive/x86_64",
@@ -9699,7 +9699,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play arm64-v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/android-automotive-playstore/arm64-v8a",
@@ -9752,7 +9752,7 @@
             }
           },
           "displayName": "Android Automotive with Google Play x86_64 System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-automotive-playstore-x86_64",
           "path": "system-images/android-35-ext15/android-automotive-playstore/x86_64",
@@ -9795,7 +9795,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-arm64-v8a",
           "path": "system-images/android-35-ext15/android-wear/arm64-v8a",
@@ -9828,7 +9828,7 @@
             }
           ],
           "displayName": "Wear OS 5.1 Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-android-wear-x86_64",
           "path": "system-images/android-35-ext15/android-wear/x86_64",
@@ -9875,7 +9875,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis/arm64-v8a",
@@ -9924,7 +9924,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis-x86_64",
           "path": "system-images/android-35-ext15/google_apis/x86_64",
@@ -9975,7 +9975,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-35x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-35-ext15/google_apis_playstore/arm64-v8a",
@@ -10024,7 +10024,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-35x-google_apis_playstore-x86_64",
           "path": "system-images/android-35-ext15/google_apis_playstore/x86_64",
@@ -10077,7 +10077,7 @@
             }
           },
           "displayName": "Android TV ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-arm64-v8a",
           "path": "system-images/android-36/android-tv/arm64-v8a",
@@ -10122,7 +10122,7 @@
             }
           },
           "displayName": "Android TV Intel x86 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86",
           "path": "system-images/android-36/android-tv/x86",
@@ -10167,7 +10167,7 @@
             }
           },
           "displayName": "Android TV Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-android-tv-x86_64",
           "path": "system-images/android-36/android-tv/x86_64",
@@ -10202,7 +10202,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36/android-wear-signed/arm64-v8a",
@@ -10235,7 +10235,7 @@
             }
           ],
           "displayName": "Wear OS 6.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-android-wear-signed-x86_64",
           "path": "system-images/android-36/android-wear-signed/x86_64",
@@ -10282,7 +10282,7 @@
             }
           },
           "displayName": "ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-default-arm64-v8a",
           "path": "system-images/android-36/default/arm64-v8a",
@@ -10327,7 +10327,7 @@
             }
           },
           "displayName": "Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-default-x86_64",
           "path": "system-images/android-36/default/x86_64",
@@ -10374,7 +10374,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis-arm64-v8a",
           "path": "system-images/android-36/google_apis/arm64-v8a",
@@ -10423,7 +10423,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis-x86_64",
           "path": "system-images/android-36/google_apis/x86_64",
@@ -10474,7 +10474,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore/arm64-v8a",
@@ -10523,7 +10523,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore-x86_64",
           "path": "system-images/android-36/google_apis_playstore/x86_64",
@@ -10574,7 +10574,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_playstore_ps16k/arm64-v8a",
@@ -10627,7 +10627,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_playstore_ps16k/x86_64",
@@ -10682,7 +10682,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36/google_apis_ps16k/arm64-v8a",
@@ -10735,7 +10735,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36-google_apis_ps16k-x86_64",
           "path": "system-images/android-36/google_apis_ps16k/x86_64",
@@ -10780,7 +10780,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-arm64-v8a",
           "path": "system-images/android-36.1/android-wear-signed/arm64-v8a",
@@ -10813,7 +10813,7 @@
             }
           ],
           "displayName": "Wear OS 6.1 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36.1-android-wear-signed-x86_64",
           "path": "system-images/android-36.1/android-wear-signed/x86_64",
@@ -10860,7 +10860,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis-arm64-v8a",
           "path": "system-images/android-36.1/google_apis/arm64-v8a",
@@ -10909,7 +10909,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis-x86_64",
           "path": "system-images/android-36.1/google_apis/x86_64",
@@ -10960,7 +10960,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore/arm64-v8a",
@@ -11009,7 +11009,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore/x86_64",
@@ -11060,7 +11060,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/arm64-v8a",
@@ -11113,7 +11113,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_playstore_ps16k/x86_64",
@@ -11168,7 +11168,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-36.1/google_apis_ps16k/arm64-v8a",
@@ -11221,7 +11221,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-36.1/google_apis_ps16k/x86_64",
@@ -11278,7 +11278,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis/arm64-v8a",
@@ -11327,7 +11327,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis-x86_64",
           "path": "system-images/android-36-ext19/google_apis/x86_64",
@@ -11378,7 +11378,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-36x-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-36-ext19/google_apis_playstore/arm64-v8a",
@@ -11427,7 +11427,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-36x-google_apis_playstore-x86_64",
           "path": "system-images/android-36-ext19/google_apis_playstore/x86_64",
@@ -11468,7 +11468,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 ARM 64 v8a System Image (signed)",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-arm64-v8a",
           "path": "system-images/android-37.0/android-wear-signed/arm64-v8a",
@@ -11501,7 +11501,7 @@
             }
           ],
           "displayName": "Wear OS 7.0 Intel x86_64 Atom System Image (signed)",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.0-android-wear-signed-x86_64",
           "path": "system-images/android-37.0/android-wear-signed/x86_64",
@@ -11548,7 +11548,7 @@
             }
           },
           "displayName": "Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis-arm64-v8a",
           "path": "system-images/android-37.0/google_apis/arm64-v8a",
@@ -11601,7 +11601,7 @@
             }
           },
           "displayName": "Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis-x86_64",
           "path": "system-images/android-37.0/google_apis/x86_64",
@@ -11656,7 +11656,7 @@
             }
           },
           "displayName": "Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore/arm64-v8a",
@@ -11709,7 +11709,7 @@
             }
           },
           "displayName": "Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore/x86_64",
@@ -11746,9 +11746,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "ef7d53e7b2fba3cf00917364f6d3e4f6dbebe7b4",
-              "size": 2308466820,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.0_r06.zip"
+              "sha1": "069f7d13a78bc96034bc0d4e490dbb804c658e0a",
+              "size": 2215923493,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.0_r07.zip"
             }
           ],
           "dependencies": {
@@ -11759,20 +11759,21 @@
               "min-revision:0": {
                 "major:0": "36",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "6"
               }
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "37.0-google_apis_playstore_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
+            "abi:6": "arm64-v8a",
             "abi:7": "arm64-v8a",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11792,6 +11793,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:6": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11803,9 +11808,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "8eaeeceb77452c018c3f6b589913cdc45222a87f",
-              "size": 2311061454,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.0_r06.zip"
+              "sha1": "ef188725fe9e63a05f9543e53ab4bb3230d40db4",
+              "size": 2217434979,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.0_r07.zip"
             }
           ],
           "dependencies": {
@@ -11816,20 +11821,21 @@
               "min-revision:0": {
                 "major:0": "36",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "6"
               }
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_playstore_ps16k/x86_64",
           "revision": "37.0-google_apis_playstore_ps16k-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
+            "abi:6": "x86_64",
             "abi:7": "x86_64",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11849,6 +11855,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:6": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11862,9 +11872,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "06ae085fdf86b6bcce3c3f8a8d37aebe3cc2101e",
-              "size": 2192196128,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.0_r06.zip"
+              "sha1": "a661370122e12de2a9d81da44c838511b3c89277",
+              "size": 2101816074,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.0_r07.zip"
             }
           ],
           "dependencies": {
@@ -11875,20 +11885,21 @@
               "min-revision:0": {
                 "major:0": "36",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "6"
               }
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.0-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.0/google_apis_ps16k/arm64-v8a",
           "revision": "37.0-google_apis_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
+            "abi:6": "arm64-v8a",
             "abi:7": "arm64-v8a",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11908,6 +11919,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:6": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11919,9 +11934,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "0edc4b2fba9fd684113224f1a9fb52133b4fc2c8",
-              "size": 2172129969,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.0_r06.zip"
+              "sha1": "9c50c3299708039310c98c94d698a75861b2f1bf",
+              "size": 2081395296,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.0_r07.zip"
             }
           ],
           "dependencies": {
@@ -11932,20 +11947,21 @@
               "min-revision:0": {
                 "major:0": "36",
                 "micro:2": "11",
-                "minor:1": "5"
+                "minor:1": "6"
               }
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.0-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.0/google_apis_ps16k/x86_64",
           "revision": "37.0-google_apis_ps16k-x86_64",
           "revision-details": {
-            "major:0": "6"
+            "major:0": "7"
           },
           "type-details": {
+            "abi:6": "x86_64",
             "abi:7": "x86_64",
             "api-level:0": "37.0",
             "base-extension:2": "true",
@@ -11965,6 +11981,10 @@
               "display:1": "AI Glasses Compatible",
               "id:0": "ai_glasses_compatible"
             },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            },
             "vendor:6": {
               "display:1": "Google Inc.",
               "id:0": "google"
@@ -11980,9 +12000,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "5fb57f9fffcb2975e7082eeb8a30cfcb8c7dfaa2",
-              "size": 2127015004,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.1_r08.zip"
+              "sha1": "26be7d5274e6f5455b0028cdaa98b950d19c3077",
+              "size": 2127264536,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.1_r09.zip"
             }
           ],
           "dependencies": {
@@ -11998,13 +12018,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "37.1-google_apis_playstore_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "8"
+            "major:0": "9"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -12033,9 +12053,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "8fda4be531c62d87a9f4025f869a511de8ecc383",
-              "size": 2198737325,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.1_r08.zip"
+              "sha1": "d1e31a6c6bf800479f4a552c941eb0169c3eced3",
+              "size": 2199005985,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.1_r09.zip"
             }
           ],
           "dependencies": {
@@ -12051,13 +12071,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_playstore_ps16k/x86_64",
           "revision": "37.1-google_apis_playstore_ps16k-x86_64",
           "revision-details": {
-            "major:0": "8"
+            "major:0": "9"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12088,9 +12108,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "c15415a5c03eb128cf86c050bef302e117e62cab",
-              "size": 2098361492,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.1_r08.zip"
+              "sha1": "244d8b70618d9a56ac8e8f4f5f65a9f72e2b15a5",
+              "size": 2098641986,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.1_r09.zip"
             }
           ],
           "dependencies": {
@@ -12106,13 +12126,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-37.1-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.1/google_apis_ps16k/arm64-v8a",
           "revision": "37.1-google_apis_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "8"
+            "major:0": "9"
           },
           "type-details": {
             "abi:6": "arm64-v8a",
@@ -12141,9 +12161,9 @@
             {
               "arch": "all",
               "os": "all",
-              "sha1": "f1bcb91783e9f780260c3aab39b6c96eaee29b20",
-              "size": 2177744458,
-              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.1_r08.zip"
+              "sha1": "35c0da1cd298f3426a5b48233f59515097446a28",
+              "size": 2178012675,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.1_r09.zip"
             }
           ],
           "dependencies": {
@@ -12159,13 +12179,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-37.1-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.1/google_apis_ps16k/x86_64",
           "revision": "37.1-google_apis_ps16k-x86_64",
           "revision-details": {
-            "major:0": "8"
+            "major:0": "9"
           },
           "type-details": {
             "abi:6": "x86_64",
@@ -12191,6 +12211,224 @@
         }
       }
     },
+    "37.2": {
+      "google_apis_playstore_ps16k": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "9d22f8df90540bf69e485678112b650327946182",
+              "size": 2392933986,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/arm64-v8a-playstore-ps16k-37.2_r06.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "36",
+                "micro:2": "11",
+                "minor:1": "5"
+              }
+            }
+          },
+          "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
+          "last-available-day": 20735,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-37.2-google_apis_playstore_ps16k-arm64-v8a",
+          "path": "system-images/android-37.2/google_apis_playstore_ps16k/arm64-v8a",
+          "revision": "37.2-google_apis_playstore_ps16k-arm64-v8a",
+          "revision-details": {
+            "major:0": "6"
+          },
+          "type-details": {
+            "abi:6": "arm64-v8a",
+            "api-level:0": "37.2",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "24",
+            "tag:3": {
+              "display:1": "Google APIs PlayStore",
+              "id:0": "google_apis_playstore"
+            },
+            "tag:4": {
+              "display:1": "Page Size 16KB",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "6c047cb5139cba013588ed56c2022e3f60f8c3d2",
+              "size": 2461856017,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis_playstore/x86_64-playstore-ps16k-37.2_r06.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "36",
+                "micro:2": "11",
+                "minor:1": "5"
+              }
+            }
+          },
+          "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
+          "last-available-day": 20735,
+          "license": "android-sdk-license",
+          "name": "system-image-37.2-google_apis_playstore_ps16k-x86_64",
+          "path": "system-images/android-37.2/google_apis_playstore_ps16k/x86_64",
+          "revision": "37.2-google_apis_playstore_ps16k-x86_64",
+          "revision-details": {
+            "major:0": "6"
+          },
+          "type-details": {
+            "abi:6": "x86_64",
+            "api-level:0": "37.2",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "24",
+            "tag:3": {
+              "display:1": "Google APIs PlayStore",
+              "id:0": "google_apis_playstore"
+            },
+            "tag:4": {
+              "display:1": "Page Size 16KB",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      },
+      "google_apis_ps16k": {
+        "arm64-v8a": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "efeb41ddbfefaf9b482204b4813bd62b9c650fe1",
+              "size": 2361918196,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/arm64-v8a-ps16k-37.2_r06.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "36",
+                "micro:2": "11",
+                "minor:1": "5"
+              }
+            }
+          },
+          "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
+          "last-available-day": 20735,
+          "license": "android-sdk-arm-dbt-license",
+          "name": "system-image-37.2-google_apis_ps16k-arm64-v8a",
+          "path": "system-images/android-37.2/google_apis_ps16k/arm64-v8a",
+          "revision": "37.2-google_apis_ps16k-arm64-v8a",
+          "revision-details": {
+            "major:0": "6"
+          },
+          "type-details": {
+            "abi:6": "arm64-v8a",
+            "api-level:0": "37.2",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "24",
+            "tag:3": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "tag:4": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        },
+        "x86_64": {
+          "archives": [
+            {
+              "arch": "all",
+              "os": "all",
+              "sha1": "1153098a1544c160a9a4d8094e2647a48408ac5f",
+              "size": 2441741421,
+              "url": "https://dl.google.com/android/repository/sys-img/google_apis/x86_64-ps16k-37.2_r06.zip"
+            }
+          ],
+          "dependencies": {
+            "dependency:0": {
+              "element-attributes": {
+                "path": "emulator"
+              },
+              "min-revision:0": {
+                "major:0": "36",
+                "micro:2": "11",
+                "minor:1": "5"
+              }
+            }
+          },
+          "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
+          "last-available-day": 20735,
+          "license": "android-sdk-license",
+          "name": "system-image-37.2-google_apis_ps16k-x86_64",
+          "path": "system-images/android-37.2/google_apis_ps16k/x86_64",
+          "revision": "37.2-google_apis_ps16k-x86_64",
+          "revision-details": {
+            "major:0": "6"
+          },
+          "type-details": {
+            "abi:6": "x86_64",
+            "api-level:0": "37.2",
+            "base-extension:2": "true",
+            "element-attributes": {
+              "xsi:type": "ns12:sysImgDetailsType"
+            },
+            "extension-level:1": "24",
+            "tag:3": {
+              "display:1": "Google APIs",
+              "id:0": "google_apis"
+            },
+            "tag:4": {
+              "display:1": "16 KB Page Size",
+              "id:0": "page_size_16kb"
+            },
+            "vendor:5": {
+              "display:1": "Google Inc.",
+              "id:0": "google"
+            }
+          }
+        }
+      }
+    },
     "CANARY": {
       "google_apis_playstore_ps16k": {
         "arm64-v8a": {
@@ -12216,23 +12454,23 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-arm64-v8a",
-          "path": "system-images/android-CANARY/google_apis_playstore_ps16k/arm64-v8a",
+          "path": "system-images/android-canary-20261007/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "CANARY-google_apis_playstore_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "15"
+            "major:0": "17"
           },
           "type-details": {
             "abi:8": "arm64-v8a",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "24",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -12274,23 +12512,23 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_playstore_ps16k-x86_64",
-          "path": "system-images/android-CANARY/google_apis_playstore_ps16k/x86_64",
+          "path": "system-images/android-canary-20261007/google_apis_playstore_ps16k/x86_64",
           "revision": "CANARY-google_apis_playstore_ps16k-x86_64",
           "revision-details": {
-            "major:0": "15"
+            "major:0": "17"
           },
           "type-details": {
             "abi:8": "x86_64",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "24",
             "tag:4": {
               "display:1": "Google APIs PlayStore",
               "id:0": "google_apis_playstore"
@@ -12334,23 +12572,23 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CANARY-google_apis_ps16k-arm64-v8a",
-          "path": "system-images/android-CANARY/google_apis_ps16k/arm64-v8a",
+          "path": "system-images/android-canary-20261007/google_apis_ps16k/arm64-v8a",
           "revision": "CANARY-google_apis_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "15"
+            "major:0": "17"
           },
           "type-details": {
             "abi:8": "arm64-v8a",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "24",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -12392,23 +12630,23 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-CANARY-google_apis_ps16k-x86_64",
-          "path": "system-images/android-CANARY/google_apis_ps16k/x86_64",
+          "path": "system-images/android-canary-20261007/google_apis_ps16k/x86_64",
           "revision": "CANARY-google_apis_ps16k-x86_64",
           "revision-details": {
-            "major:0": "15"
+            "major:0": "17"
           },
           "type-details": {
             "abi:8": "x86_64",
-            "api-level:0": "37.1",
+            "api-level:0": "37.2",
             "base-extension:3": "true",
             "codename:1": "CANARY",
             "element-attributes": {
               "xsi:type": "ns12:sysImgDetailsType"
             },
-            "extension-level:2": "23",
+            "extension-level:2": "24",
             "tag:4": {
               "display:1": "Google APIs",
               "id:0": "google_apis"
@@ -12454,7 +12692,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/arm64-v8a",
@@ -12508,7 +12746,7 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_playstore_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_playstore_ps16k/x86_64",
@@ -12564,7 +12802,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-arm64-v8a",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/arm64-v8a",
@@ -12618,7 +12856,7 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-CinnamonBun-google_apis_ps16k-x86_64",
           "path": "system-images/android-37.2-beta1/google_apis_ps16k/x86_64",
@@ -12676,13 +12914,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-arm64-v8a",
-          "path": "system-images/android-37.2-beta2/google_apis_playstore_ps16k/arm64-v8a",
+          "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/arm64-v8a",
           "revision": "DEV-google_apis_playstore_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "3"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
@@ -12730,13 +12968,13 @@
             }
           },
           "displayName": "16 KB Page Size Google Play Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_playstore_ps16k-x86_64",
-          "path": "system-images/android-37.2-beta2/google_apis_playstore_ps16k/x86_64",
+          "path": "system-images/android-37.2-beta3/google_apis_playstore_ps16k/x86_64",
           "revision": "DEV-google_apis_playstore_ps16k-x86_64",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "3"
           },
           "type-details": {
             "abi:7": "x86_64",
@@ -12786,13 +13024,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs ARM 64 v8a System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-arm-dbt-license",
           "name": "system-image-DEV-google_apis_ps16k-arm64-v8a",
-          "path": "system-images/android-37.2-beta2/google_apis_ps16k/arm64-v8a",
+          "path": "system-images/android-37.2-beta3/google_apis_ps16k/arm64-v8a",
           "revision": "DEV-google_apis_ps16k-arm64-v8a",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "3"
           },
           "type-details": {
             "abi:7": "arm64-v8a",
@@ -12840,13 +13078,13 @@
             }
           },
           "displayName": "16 KB Page Size Google APIs Intel x86_64 Atom System Image",
-          "last-available-day": 20676,
+          "last-available-day": 20735,
           "license": "android-sdk-license",
           "name": "system-image-DEV-google_apis_ps16k-x86_64",
-          "path": "system-images/android-37.2-beta2/google_apis_ps16k/x86_64",
+          "path": "system-images/android-37.2-beta3/google_apis_ps16k/x86_64",
           "revision": "DEV-google_apis_ps16k-x86_64",
           "revision-details": {
-            "major:0": "2"
+            "major:0": "3"
           },
           "type-details": {
             "abi:7": "x86_64",
@@ -12893,17 +13131,17 @@
     "build": "0.1.1",
     "build-tools": "37.0.0",
     "cmake": "4.1.2",
-    "cmdline-tools": "22.0",
-    "emulator": "37.1.11",
+    "cmdline-tools": "23.0",
+    "emulator": "37.2.12",
     "emulators": "0",
-    "ndk": "29.0.14206865",
+    "ndk": "30.0.16248370",
     "ndk-bundle": "22.1.7171670",
     "platform-tools": "37.0.1",
-    "platforms": "37.1",
+    "platforms": "37.2",
     "skiaparser": "8",
-    "sources": "37.1",
+    "sources": "37.2",
     "tools": "26.1.1",
-    "fingerprint": "c9083822a6670d26"
+    "fingerprint": "9529415a949efd74"
   },
   "licenses": {
     "android-googletv-license": [
@@ -12971,7 +13209,7 @@
           }
         ],
         "displayName": "Lightbuild",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build",
         "path": "build/lightbuild/0.0.10-alpha01",
@@ -12988,6 +13226,104 @@
           }
         }
       },
+      "0.0.20-rc01": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "1a6c30be556dc1f8377eb67790e84aa0d2898b09",
+            "size": 63089404,
+            "url": "https://dl.google.com/android/repository/lume-daemon-linux_x64-16311758.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "fde9b31e3117c07bd30fafb86397ff198bb95854",
+            "size": 61192929,
+            "url": "https://dl.google.com/android/repository/lume-daemon-darwin_x64-16311758.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "9d1a4a977e1987e455e5bc0c4c1b41239fa54c75",
+            "size": 60324690,
+            "url": "https://dl.google.com/android/repository/lume-daemon-darwin_aarch64-16311758.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "ec733db5e928368145a58ab0e773da0c5cd23fc7",
+            "size": 61150048,
+            "url": "https://dl.google.com/android/repository/lume-daemon-windows_x64-16311758.zip"
+          }
+        ],
+        "displayName": "Lightbuild",
+        "last-available-day": 20735,
+        "license": "android-sdk-preview-license",
+        "name": "build",
+        "path": "build/lightbuild/0.0.20-alpha01",
+        "revision": "0.0.20-rc01",
+        "revision-details": {
+          "major:0": "0",
+          "micro:2": "20",
+          "minor:1": "0",
+          "preview:3": "01"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "0.0.20-rc02": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "75ce2f260cc3daca21660e31f386ab0420a08966",
+            "size": 93153007,
+            "url": "https://dl.google.com/android/repository/lume-daemon-linux_x64-16426721.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "a1b43a341e954dc699684bc491c90ea4cd5800be",
+            "size": 90947250,
+            "url": "https://dl.google.com/android/repository/lume-daemon-darwin_x64-16426721.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "11a1392e7f23c24e664db7f7393f3e8d2cc61165",
+            "size": 90339211,
+            "url": "https://dl.google.com/android/repository/lume-daemon-darwin_aarch64-16426721.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "77d23eed621098e69b342bd87a9837c833463a9f",
+            "size": 90692669,
+            "url": "https://dl.google.com/android/repository/lume-daemon-windows_x64-16426721.zip"
+          }
+        ],
+        "displayName": "Lightbuild",
+        "last-available-day": 20735,
+        "license": "android-sdk-preview-license",
+        "name": "build",
+        "path": "build/lightbuild/0.0.20-alpha02",
+        "revision": "0.0.20-rc02",
+        "revision-details": {
+          "major:0": "0",
+          "micro:2": "20",
+          "minor:1": "0",
+          "preview:3": "02"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "0.1.1": {
         "archives": [
           {
@@ -12999,7 +13335,7 @@
           }
         ],
         "displayName": "Android Project Templates",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build",
         "path": "build/templates",
@@ -13042,7 +13378,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 17",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13084,7 +13420,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13126,7 +13462,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13168,7 +13504,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 18.1.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13210,7 +13546,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13252,7 +13588,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13294,7 +13630,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13336,7 +13672,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13378,7 +13714,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 19.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/19.1.0",
@@ -13419,7 +13755,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 20",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/20.0.0",
@@ -13460,7 +13796,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13502,7 +13838,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13544,7 +13880,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13586,7 +13922,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13628,7 +13964,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13670,7 +14006,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 21.1.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/21.1.2",
@@ -13711,7 +14047,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13753,7 +14089,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 22.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/22.0.1",
@@ -13794,7 +14130,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -13836,7 +14172,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.1",
@@ -13877,7 +14213,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.2",
@@ -13918,7 +14254,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 23.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/23.0.3",
@@ -13959,7 +14295,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.0",
@@ -14000,7 +14336,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.1",
@@ -14041,7 +14377,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.2",
@@ -14082,7 +14418,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 24.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/24.0.3",
@@ -14123,7 +14459,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.0",
@@ -14164,7 +14500,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.1",
@@ -14205,7 +14541,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.2",
@@ -14246,7 +14582,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 25.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/25.0.3",
@@ -14287,7 +14623,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.0",
@@ -14328,7 +14664,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.1",
@@ -14369,7 +14705,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.2",
@@ -14410,7 +14746,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 26.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/26.0.3",
@@ -14451,7 +14787,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.0",
@@ -14492,7 +14828,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.1",
@@ -14533,7 +14869,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.2",
@@ -14574,7 +14910,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 27.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/27.0.3",
@@ -14615,7 +14951,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.0",
@@ -14656,7 +14992,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14699,7 +15035,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28-rc2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14742,7 +15078,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.1",
@@ -14783,7 +15119,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.2",
@@ -14824,7 +15160,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 28.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/28.0.3",
@@ -14865,7 +15201,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.0",
@@ -14906,7 +15242,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14949,7 +15285,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -14992,7 +15328,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29-rc3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "obsolete": "true",
@@ -15035,7 +15371,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.1",
@@ -15076,7 +15412,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.2",
@@ -15117,7 +15453,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 29.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/29.0.3",
@@ -15158,7 +15494,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.0",
@@ -15199,7 +15535,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.1",
@@ -15240,7 +15576,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.2",
@@ -15281,7 +15617,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 30.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/30.0.3",
@@ -15322,7 +15658,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 31",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/31.0.0",
@@ -15363,7 +15699,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/32.0.0",
@@ -15404,7 +15740,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 32.1-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/32.1.0-rc1",
@@ -15446,7 +15782,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.0",
@@ -15487,7 +15823,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.1",
@@ -15528,7 +15864,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.2",
@@ -15569,7 +15905,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 33.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/33.0.3",
@@ -15610,7 +15946,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0",
@@ -15651,7 +15987,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc1",
@@ -15693,7 +16029,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc2",
@@ -15735,7 +16071,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 34-rc3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/34.0.0-rc3",
@@ -15777,7 +16113,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0",
@@ -15818,7 +16154,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc1",
@@ -15860,7 +16196,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc2",
@@ -15902,7 +16238,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc3",
@@ -15944,7 +16280,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35-rc4",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/35.0.0-rc4",
@@ -15986,7 +16322,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 35.0.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/35.0.1",
@@ -16027,7 +16363,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0",
@@ -16068,7 +16404,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc1",
@@ -16110,7 +16446,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc3",
@@ -16152,7 +16488,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc4",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc4",
@@ -16194,7 +16530,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36-rc5",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.0.0-rc5",
@@ -16236,7 +16572,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0",
@@ -16277,7 +16613,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 36.1-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/36.1.0-rc1",
@@ -16319,7 +16655,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0",
@@ -16360,7 +16696,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc1",
@@ -16402,7 +16738,7 @@
           }
         ],
         "displayName": "Android SDK Build-Tools 37-rc2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "build-tools",
         "path": "build-tools/37.0.0-rc2",
@@ -16453,7 +16789,7 @@
           }
         ],
         "displayName": "CMake 3.10.2.4988404",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.10.2.4988404",
@@ -16494,7 +16830,7 @@
           }
         ],
         "displayName": "CMake 3.18.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.18.1",
@@ -16535,7 +16871,7 @@
           }
         ],
         "displayName": "CMake 3.22.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.22.1",
@@ -16576,7 +16912,7 @@
           }
         ],
         "displayName": "CMake 3.30.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.3",
@@ -16617,7 +16953,7 @@
           }
         ],
         "displayName": "CMake 3.30.4",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.4",
@@ -16658,7 +16994,7 @@
           }
         ],
         "displayName": "CMake 3.30.5",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.30.5",
@@ -16699,7 +17035,7 @@
           }
         ],
         "displayName": "CMake 3.31.0",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.0",
@@ -16740,7 +17076,7 @@
           }
         ],
         "displayName": "CMake 3.31.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.1",
@@ -16781,7 +17117,7 @@
           }
         ],
         "displayName": "CMake 3.31.4",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.4",
@@ -16822,7 +17158,7 @@
           }
         ],
         "displayName": "CMake 3.31.5",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.5",
@@ -16863,7 +17199,7 @@
           }
         ],
         "displayName": "CMake 3.31.6",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.31.6",
@@ -16911,7 +17247,7 @@
           }
         ],
         "displayName": "CMake 3.6.4111459",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/3.6.4111459",
@@ -16952,7 +17288,7 @@
           }
         ],
         "displayName": "CMake 4.0.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.2",
@@ -16993,7 +17329,7 @@
           }
         ],
         "displayName": "CMake 4.0.3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.0.3",
@@ -17034,7 +17370,7 @@
           }
         ],
         "displayName": "CMake 4.1.0",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.0",
@@ -17075,7 +17411,7 @@
           }
         ],
         "displayName": "CMake 4.1.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.1",
@@ -17116,7 +17452,7 @@
           }
         ],
         "displayName": "CMake 4.1.2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmake",
         "path": "cmake/4.1.2",
@@ -17159,7 +17495,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/1.0",
@@ -17199,7 +17535,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/10.0",
@@ -17239,7 +17575,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/11.0",
@@ -17279,7 +17615,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/12.0",
@@ -17319,7 +17655,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0",
@@ -17359,7 +17695,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/13.0-rc01",
@@ -17400,7 +17736,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/14.0-alpha01",
@@ -17441,7 +17777,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0",
@@ -17481,7 +17817,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/16.0-alpha01",
@@ -17522,7 +17858,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/17.0",
@@ -17562,7 +17898,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0",
@@ -17602,7 +17938,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/19.0-alpha01",
@@ -17643,7 +17979,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "obsolete": "true",
@@ -17684,7 +18020,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/2.1",
@@ -17724,7 +18060,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/20.0",
@@ -17764,7 +18100,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/21.0",
@@ -17811,7 +18147,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/22.0",
@@ -17826,6 +18162,53 @@
           }
         }
       },
+      "23.0": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "e025545c62a8e64c7559119566a569fb1dec5f60",
+            "size": 181052239,
+            "url": "https://dl.google.com/android/repository/commandlinetools-linux-16111833_latest.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "112cf9618794a997ff273537d55bee02c22abffe",
+            "size": 155582504,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac_x86_64-16111833_latest.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "ad03dc49bfacfd52c110b14104ea548b8a07e830",
+            "size": 155384151,
+            "url": "https://dl.google.com/android/repository/commandlinetools-mac_arm64-16111833_latest.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "57d04f2d75eb8e8fffc5000a987e5de4b5a63e9d",
+            "size": 154957218,
+            "url": "https://dl.google.com/android/repository/commandlinetools-win-16111833_latest.zip"
+          }
+        ],
+        "displayName": "Android SDK Command-line Tools",
+        "last-available-day": 20735,
+        "license": "android-sdk-license",
+        "name": "cmdline-tools",
+        "path": "cmdline-tools/23.0",
+        "revision": "23.0",
+        "revision-details": {
+          "major:0": "23",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "3.0": {
         "archives": [
           {
@@ -17851,7 +18234,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/3.0",
@@ -17891,7 +18274,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/4.0",
@@ -17931,7 +18314,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/5.0",
@@ -17971,7 +18354,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/6.0",
@@ -18011,7 +18394,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/7.0",
@@ -18051,7 +18434,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/8.0",
@@ -18091,7 +18474,7 @@
           }
         ],
         "displayName": "Android SDK Command-line Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "cmdline-tools",
         "path": "cmdline-tools/9.0",
@@ -18156,6 +18539,54 @@
           }
         }
       },
+      "37.2.12": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "cd7362ea55dfb86a418958138dc396e74165dd01",
+            "size": 349654171,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-16428233.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "0c08fc22f41f2e63976f5503d593f821ff11e30b",
+            "size": 488731099,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-16428233.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "3af4fe44ce82b3d88ae5678a53735f27ad729c15",
+            "size": 416112708,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-16428233.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "488ed747e82de7e9bb5247becd1ac043c7e5e85d",
+            "size": 455342868,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-16428233.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20735,
+        "license": "android-sdk-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "37.2.12",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "12",
+          "minor:1": "2"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
       "37.2.4": {
         "archives": [
           {
@@ -18203,6 +18634,54 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "37.3.3": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "ae4d823db841f6b527fe09115cc9defbfaf24a85",
+            "size": 353959232,
+            "url": "https://dl.google.com/android/repository/emulator-linux_x64-16489710.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "macosx",
+            "sha1": "dee7c5ef1eb393f0c76214aad364eaea37ddd615",
+            "size": 493027673,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_x64-16489710.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "bc90f6bcacf23a6a8a4fda40fd0bba37b99d9582",
+            "size": 420070680,
+            "url": "https://dl.google.com/android/repository/emulator-darwin_aarch64-16489710.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "4a0780da28b6e80783baf2505cab21f35b8bee56",
+            "size": 459469167,
+            "url": "https://dl.google.com/android/repository/emulator-windows_x64-16489710.zip"
+          }
+        ],
+        "displayName": "Android Emulator",
+        "last-available-day": 20735,
+        "license": "android-sdk-preview-license",
+        "name": "emulator",
+        "path": "emulator",
+        "revision": "37.3.3",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "3",
+          "minor:1": "3"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "emulators": {
@@ -18285,7 +18764,7 @@
           }
         },
         "displayName": "Android Emulator (Preview)",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "emulators",
         "path": "emulators/16013376",
@@ -18300,6 +18779,112 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "37.1.2": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "7dfd1a95ce66f950b78bb1b7c7edd48a9cb28f54",
+            "size": 519739418,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16173978.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "2442cfa47774682b371a7ac9add304c8f4b8e953",
+            "size": 472776314,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16173978.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "b69bfb9315c068b7451772014cc4d0cb7590e9d5",
+            "size": 286084841,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16173978.zip"
+          }
+        ],
+        "dependencies": {
+          "dependency:0": {
+            "element-attributes": {
+              "path": "emulator"
+            },
+            "min-revision:0": {
+              "major:0": "36",
+              "micro:2": "11",
+              "minor:1": "6"
+            }
+          }
+        },
+        "displayName": "Android Emulator (Preview)",
+        "last-available-day": 20735,
+        "license": "android-sdk-preview-license",
+        "name": "emulators",
+        "path": "emulators/16173978",
+        "revision": "37.1.2",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "2",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "37.1.3": {
+        "archives": [
+          {
+            "arch": "x64",
+            "os": "linux",
+            "sha1": "8010cd7cf4220b14fafbd5b0fb3904564594f9fa",
+            "size": 507717130,
+            "url": "https://dl.google.com/android/repository/emulator_linux_x64-16373346.zip"
+          },
+          {
+            "arch": "aarch64",
+            "os": "macosx",
+            "sha1": "a1f31ad23a69680319a4eedd0abe524e5b883e11",
+            "size": 465592620,
+            "url": "https://dl.google.com/android/repository/emulator_darwin_aarch64-16373346.zip"
+          },
+          {
+            "arch": "x64",
+            "os": "windows",
+            "sha1": "3a26aa55c372d9bd74ebfa8ad9c39d377da03a83",
+            "size": 286416689,
+            "url": "https://dl.google.com/android/repository/emulator_windows_x64-16373346.zip"
+          }
+        ],
+        "dependencies": {
+          "dependency:0": {
+            "element-attributes": {
+              "path": "emulator"
+            },
+            "min-revision:0": {
+              "major:0": "36",
+              "micro:2": "11",
+              "minor:1": "6"
+            }
+          }
+        },
+        "displayName": "Android Emulator (Preview)",
+        "last-available-day": 20735,
+        "license": "android-sdk-preview-license",
+        "name": "emulators",
+        "path": "emulators/16373346",
+        "revision": "37.1.3",
+        "revision-details": {
+          "major:0": "37",
+          "micro:2": "3",
+          "minor:1": "1"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "extras": {},
@@ -18343,7 +18928,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 16.1.4479499",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/16.1.4479499",
@@ -18398,7 +18983,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 17.2.4988734",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/17.2.4988734",
@@ -18453,7 +19038,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 18.1.5063045",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/18.1.5063045",
@@ -18508,7 +19093,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.0.5232133",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "obsolete": "true",
@@ -18564,7 +19149,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 19.2.5345600",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/19.2.5345600",
@@ -18619,7 +19204,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5392854",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -18676,7 +19261,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5471264",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "obsolete": "true",
@@ -18733,7 +19318,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.0.5594570",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.0.5594570",
@@ -18788,7 +19373,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 20.1.5948944",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/20.1.5948944",
@@ -18829,7 +19414,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6011959",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.0.6011959",
@@ -18871,7 +19456,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.0.6113669",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.0.6113669",
@@ -18912,7 +19497,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6210238",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6210238",
@@ -18961,7 +19546,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6273396",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6273396",
@@ -19010,7 +19595,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6352462",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.1.6352462",
@@ -19058,7 +19643,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.1.6363665",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/21.1.6363665",
@@ -19107,7 +19692,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.2.6472646",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.2.6472646",
@@ -19155,7 +19740,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.3.6528147",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.3.6528147",
@@ -19203,7 +19788,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 21.4.7075529",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/21.4.7075529",
@@ -19251,7 +19836,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.6917172",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/22.0.6917172",
@@ -19300,7 +19885,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.0.7026061",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.0.7026061",
@@ -19348,7 +19933,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 22.1.7171670",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/22.1.7171670",
@@ -19396,7 +19981,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7123448",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7123448",
@@ -19445,7 +20030,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7196353",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7196353",
@@ -19494,7 +20079,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7272597",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7272597",
@@ -19543,7 +20128,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7344513",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7344513",
@@ -19585,7 +20170,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7421159",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7421159",
@@ -19627,7 +20212,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7530507",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/23.0.7530507",
@@ -19669,7 +20254,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.0.7599858",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.0.7599858",
@@ -19710,7 +20295,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.1.7779620",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.1.7779620",
@@ -19751,7 +20336,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 23.2.8568313",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/23.2.8568313",
@@ -19792,7 +20377,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7856742",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7856742",
@@ -19834,7 +20419,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.7956693",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.7956693",
@@ -19876,7 +20461,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8079956",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/24.0.8079956",
@@ -19918,7 +20503,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 24.0.8215888",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/24.0.8215888",
@@ -19959,7 +20544,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8151533",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8151533",
@@ -20001,7 +20586,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8221429",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8221429",
@@ -20043,7 +20628,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8355429",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8355429",
@@ -20085,7 +20670,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8528842",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/25.0.8528842",
@@ -20127,7 +20712,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.0.8775105",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.0.8775105",
@@ -20168,7 +20753,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.1.8937393",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.1.8937393",
@@ -20209,7 +20794,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 25.2.9519653",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/25.2.9519653",
@@ -20250,7 +20835,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10404224",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10404224",
@@ -20292,7 +20877,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10636728",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/26.0.10636728",
@@ -20334,7 +20919,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.0.10792818",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.0.10792818",
@@ -20375,7 +20960,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.1.10909125",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.1.10909125",
@@ -20416,7 +21001,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.2.11394342",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.2.11394342",
@@ -20457,7 +21042,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 26.3.11579264",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/26.3.11579264",
@@ -20498,7 +21083,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11718014",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11718014",
@@ -20540,7 +21125,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.11902837",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/27.0.11902837",
@@ -20582,7 +21167,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.0.12077973",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.0.12077973",
@@ -20623,7 +21208,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.1.12297006",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.1.12297006",
@@ -20664,7 +21249,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.2.12479018",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.2.12479018",
@@ -20705,7 +21290,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 27.3.13750724",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/27.3.13750724",
@@ -20746,7 +21331,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12433566",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12433566",
@@ -20788,7 +21373,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12674087",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12674087",
@@ -20830,7 +21415,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.12916984",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/28.0.12916984",
@@ -20872,7 +21457,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.0.13004108",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.0.13004108",
@@ -20913,7 +21498,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.1.13356709",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.1.13356709",
@@ -20954,7 +21539,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 28.2.13676358",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/28.2.13676358",
@@ -20995,7 +21580,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13113456",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13113456",
@@ -21037,7 +21622,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13599879",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13599879",
@@ -21079,7 +21664,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.13846066",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.13846066",
@@ -21121,7 +21706,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14033849",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/29.0.14033849",
@@ -21163,7 +21748,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 29.0.14206865",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk",
         "path": "ndk/29.0.14206865",
@@ -21204,7 +21789,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.14904198",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.14904198",
@@ -21246,7 +21831,7 @@
           }
         ],
         "displayName": "NDK (Side by side) 30.0.15729638",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk",
         "path": "ndk/30.0.15729638",
@@ -21262,6 +21847,89 @@
             "xsi:type": "ns5:genericDetailsType"
           }
         }
+      },
+      "30.0.16138531-rc3": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "f66e852ac01a57f74bcf6fd96dcea04dda5ea392",
+            "size": 738755979,
+            "url": "https://dl.google.com/android/repository/android-ndk-r30-beta3-linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "f92d3e9526d0a62ab48bab66c0b942ee094e9f2c",
+            "size": 975105215,
+            "url": "https://dl.google.com/android/repository/android-ndk-r30-beta3-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "b89c9a0d141382a8311669a01db4af88b4067a8d",
+            "size": 728090945,
+            "url": "https://dl.google.com/android/repository/android-ndk-r30-beta3-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 30.0.16138531",
+        "last-available-day": 20735,
+        "license": "android-sdk-preview-license",
+        "name": "ndk",
+        "path": "ndk/30.0.16138531",
+        "revision": "30.0.16138531-rc3",
+        "revision-details": {
+          "major:0": "30",
+          "micro:2": "16138531",
+          "minor:1": "0",
+          "preview:3": "3"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
+      },
+      "30.0.16248370": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "linux",
+            "sha1": "5107f898313790e449e87eee2183d9a20602dee9",
+            "size": 738633529,
+            "url": "https://dl.google.com/android/repository/android-ndk-r30-linux.zip"
+          },
+          {
+            "arch": "all",
+            "os": "macosx",
+            "sha1": "c060be96767eefbb8e0a27796d6f43115fc1a0c4",
+            "size": 974984488,
+            "url": "https://dl.google.com/android/repository/android-ndk-r30-darwin.zip"
+          },
+          {
+            "arch": "all",
+            "os": "windows",
+            "sha1": "9bf167a1985fa7d4a036186b78f702eab9179408",
+            "size": 727980788,
+            "url": "https://dl.google.com/android/repository/android-ndk-r30-windows.zip"
+          }
+        ],
+        "displayName": "NDK (Side by side) 30.0.16248370",
+        "last-available-day": 20735,
+        "license": "android-sdk-license",
+        "name": "ndk",
+        "path": "ndk/30.0.16248370",
+        "revision": "30.0.16248370",
+        "revision-details": {
+          "major:0": "30",
+          "micro:2": "16248370",
+          "minor:1": "0"
+        },
+        "type-details": {
+          "element-attributes": {
+            "xsi:type": "ns5:genericDetailsType"
+          }
+        }
       }
     },
     "ndk-bundle": {
@@ -21304,7 +21972,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21359,7 +22027,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21414,7 +22082,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21469,7 +22137,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -21525,7 +22193,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21580,7 +22248,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -21637,7 +22305,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "obsolete": "true",
@@ -21694,7 +22362,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21749,7 +22417,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21790,7 +22458,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21832,7 +22500,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21873,7 +22541,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21922,7 +22590,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -21971,7 +22639,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22019,7 +22687,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22068,7 +22736,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22116,7 +22784,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22164,7 +22832,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22212,7 +22880,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22261,7 +22929,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22309,7 +22977,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22357,7 +23025,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22406,7 +23074,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22455,7 +23123,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22504,7 +23172,7 @@
           }
         ],
         "displayName": "NDK",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-preview-license",
         "name": "ndk-bundle",
         "path": "ndk-bundle",
@@ -22549,7 +23217,7 @@
           }
         ],
         "displayName": "Android SDK Platform-Tools",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platform-tools",
         "path": "platform-tools",
@@ -22578,7 +23246,7 @@
           }
         ],
         "displayName": "Android SDK Platform 10",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-10",
@@ -22611,7 +23279,7 @@
           }
         ],
         "displayName": "Android SDK Platform 11",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-11",
@@ -22644,7 +23312,7 @@
           }
         ],
         "displayName": "Android SDK Platform 12",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-12",
@@ -22677,7 +23345,7 @@
           }
         ],
         "displayName": "Android SDK Platform 13",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-13",
@@ -22710,7 +23378,7 @@
           }
         ],
         "displayName": "Android SDK Platform 14",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-14",
@@ -22743,7 +23411,7 @@
           }
         ],
         "displayName": "Android SDK Platform 15",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-15",
@@ -22776,7 +23444,7 @@
           }
         ],
         "displayName": "Android SDK Platform 16",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-16",
@@ -22809,7 +23477,7 @@
           }
         ],
         "displayName": "Android SDK Platform 17",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-17",
@@ -22842,7 +23510,7 @@
           }
         ],
         "displayName": "Android SDK Platform 18",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-18",
@@ -22875,7 +23543,7 @@
           }
         ],
         "displayName": "Android SDK Platform 19",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-19",
@@ -22922,7 +23590,7 @@
           }
         ],
         "displayName": "Android SDK Platform 2",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -22956,7 +23624,7 @@
           }
         ],
         "displayName": "Android SDK Platform 20",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-20",
@@ -22989,7 +23657,7 @@
           }
         ],
         "displayName": "Android SDK Platform 21",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-21",
@@ -23022,7 +23690,7 @@
           }
         ],
         "displayName": "Android SDK Platform 22",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-22",
@@ -23055,7 +23723,7 @@
           }
         ],
         "displayName": "Android SDK Platform 23",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-23",
@@ -23088,7 +23756,7 @@
           }
         ],
         "displayName": "Android SDK Platform 24",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-24",
@@ -23121,7 +23789,7 @@
           }
         ],
         "displayName": "Android SDK Platform 25",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-25",
@@ -23154,7 +23822,7 @@
           }
         ],
         "displayName": "Android SDK Platform 26",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-26",
@@ -23187,7 +23855,7 @@
           }
         ],
         "displayName": "Android SDK Platform 27",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-27",
@@ -23220,7 +23888,7 @@
           }
         ],
         "displayName": "Android SDK Platform 28",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-28",
@@ -23253,7 +23921,7 @@
           }
         ],
         "displayName": "Android SDK Platform 29",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-29",
@@ -23300,7 +23968,7 @@
           }
         ],
         "displayName": "Android SDK Platform 3",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -23334,7 +24002,7 @@
           }
         ],
         "displayName": "Android SDK Platform 30",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-30",
@@ -23367,7 +24035,7 @@
           }
         ],
         "displayName": "Android SDK Platform 31",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-31",
@@ -23400,7 +24068,7 @@
           }
         ],
         "displayName": "Android SDK Platform 32",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-32",
@@ -23433,7 +24101,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33",
@@ -23467,7 +24135,7 @@
           }
         ],
         "displayName": "Android SDK Platform 33-ext5",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-33-ext5",
@@ -23501,7 +24169,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -23536,7 +24204,7 @@
           }
         ],
         "displayName": "Android SDK Platform 34-ext12",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-34-ext12",
@@ -23569,7 +24237,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35",
@@ -23602,7 +24270,7 @@
           }
         ],
         "displayName": "Android SDK Platform 35-ext15",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-35-ext15",
@@ -23635,7 +24303,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36",
@@ -23668,7 +24336,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36.1",
@@ -23701,7 +24369,7 @@
           }
         ],
         "displayName": "Android SDK Platform 36-ext19",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-36-ext19",
@@ -23734,7 +24402,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.0",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.0",
@@ -23768,7 +24436,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.1",
@@ -23791,6 +24459,40 @@
           }
         }
       },
+      "37.2": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "all",
+            "sha1": "4bec12a02162ff6852df50b5fcf8ee762b050966",
+            "size": 68056472,
+            "url": "https://dl.google.com/android/repository/platform-37.2_r01.zip"
+          }
+        ],
+        "displayName": "Android SDK Platform 37.2",
+        "last-available-day": 20735,
+        "license": "android-sdk-license",
+        "name": "platforms",
+        "path": "platforms/android-37.2",
+        "revision": "37.2",
+        "revision-details": {
+          "major:0": "1"
+        },
+        "type-details": {
+          "api-level:0": "37.2",
+          "base-extension:3": "true",
+          "codename:1": {},
+          "element-attributes": {
+            "xsi:type": "ns11:platformDetailsType"
+          },
+          "extension-level:2": "24",
+          "layoutlib:4": {
+            "element-attributes": {
+              "api": "15"
+            }
+          }
+        }
+      },
       "4": {
         "archives": [
           {
@@ -23816,7 +24518,7 @@
           }
         ],
         "displayName": "Android SDK Platform 4",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -23864,7 +24566,7 @@
           }
         ],
         "displayName": "Android SDK Platform 5",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -23912,7 +24614,7 @@
           }
         ],
         "displayName": "Android SDK Platform 6",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -23946,7 +24648,7 @@
           }
         ],
         "displayName": "Android SDK Platform 7",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-7",
@@ -23979,7 +24681,7 @@
           }
         ],
         "displayName": "Android SDK Platform 8",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-8",
@@ -24012,7 +24714,7 @@
           }
         ],
         "displayName": "Android SDK Platform 9",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-9",
@@ -24044,23 +24746,23 @@
             "url": "https://dl.google.com/android/repository/platform-CANARY_r15.zip"
           }
         ],
-        "displayName": "Android SDK Platform CANARY",
-        "last-available-day": 20676,
+        "displayName": "Android SDK Platform canary-20261007",
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
-        "path": "platforms/android-CANARY",
+        "path": "platforms/android-canary-20261007",
         "revision": "CANARY",
         "revision-details": {
-          "major:0": "15"
+          "major:0": "17"
         },
         "type-details": {
-          "api-level:0": "37.1",
+          "api-level:0": "37.2",
           "base-extension:3": "true",
           "codename:1": "CANARY",
           "element-attributes": {
             "xsi:type": "ns11:platformDetailsType"
           },
-          "extension-level:2": "23",
+          "extension-level:2": "24",
           "layoutlib:4": {
             "element-attributes": {
               "api": "15"
@@ -24079,7 +24781,7 @@
           }
         ],
         "displayName": "Android SDK Platform 37.2-beta1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "path": "platforms/android-37.2-beta1",
@@ -24112,14 +24814,14 @@
             "url": "https://dl.google.com/android/repository/platform-37.2-beta2_r02.zip"
           }
         ],
-        "displayName": "Android SDK Platform 37.2-beta2",
-        "last-available-day": 20676,
+        "displayName": "Android SDK Platform 37.2-beta3",
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
-        "path": "platforms/android-37.2-beta2",
+        "path": "platforms/android-37.2-beta3",
         "revision": "DEV",
         "revision-details": {
-          "major:0": "2"
+          "major:0": "3"
         },
         "type-details": {
           "api-level:0": "37.1",
@@ -24147,7 +24849,7 @@
           }
         ],
         "displayName": "Android SDK Platform UpsideDownCake",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "platforms",
         "obsolete": "true",
@@ -24198,7 +24900,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API S",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/2",
@@ -24237,7 +24939,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 29-30",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/1",
@@ -24283,7 +24985,7 @@
           }
         ],
         "displayName": "Layout Inspector image server for API 31-36",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "skiaparser",
         "path": "skiaparser/3",
@@ -24310,7 +25012,7 @@
           }
         ],
         "displayName": "Sources for Android 14",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "obsolete": "true",
@@ -24339,7 +25041,7 @@
           }
         ],
         "displayName": "Sources for Android 15",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-15",
@@ -24367,7 +25069,7 @@
           }
         ],
         "displayName": "Sources for Android 16",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-16",
@@ -24395,7 +25097,7 @@
           }
         ],
         "displayName": "Sources for Android 17",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-17",
@@ -24423,7 +25125,7 @@
           }
         ],
         "displayName": "Sources for Android 18",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-18",
@@ -24451,7 +25153,7 @@
           }
         ],
         "displayName": "Sources for Android 19",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-19",
@@ -24479,7 +25181,7 @@
           }
         ],
         "displayName": "Sources for Android 20",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-20",
@@ -24507,7 +25209,7 @@
           }
         ],
         "displayName": "Sources for Android 21",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-21",
@@ -24535,7 +25237,7 @@
           }
         ],
         "displayName": "Sources for Android 22",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-22",
@@ -24563,7 +25265,7 @@
           }
         ],
         "displayName": "Sources for Android 23",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-23",
@@ -24591,7 +25293,7 @@
           }
         ],
         "displayName": "Sources for Android 24",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-24",
@@ -24619,7 +25321,7 @@
           }
         ],
         "displayName": "Sources for Android 25",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-25",
@@ -24647,7 +25349,7 @@
           }
         ],
         "displayName": "Sources for Android 26",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-26",
@@ -24675,7 +25377,7 @@
           }
         ],
         "displayName": "Sources for Android 27",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-27",
@@ -24703,7 +25405,7 @@
           }
         ],
         "displayName": "Sources for Android 28",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-28",
@@ -24731,7 +25433,7 @@
           }
         ],
         "displayName": "Sources for Android 29",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-29",
@@ -24759,7 +25461,7 @@
           }
         ],
         "displayName": "Sources for Android 30",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-30",
@@ -24787,7 +25489,7 @@
           }
         ],
         "displayName": "Sources for Android 31",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-31",
@@ -24815,7 +25517,7 @@
           }
         ],
         "displayName": "Sources for Android 32",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-32",
@@ -24843,7 +25545,7 @@
           }
         ],
         "displayName": "Sources for Android 33",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-33",
@@ -24872,7 +25574,7 @@
           }
         ],
         "displayName": "Sources for Android 34",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-34",
@@ -24901,7 +25603,7 @@
           }
         ],
         "displayName": "Sources for Android 35",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-35",
@@ -24930,7 +25632,7 @@
           }
         ],
         "displayName": "Sources for Android 36",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36",
@@ -24958,7 +25660,7 @@
           }
         ],
         "displayName": "Sources for Android 36.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-36.1",
@@ -24986,7 +25688,7 @@
           }
         ],
         "displayName": "Sources for Android 37.0",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.0",
@@ -25015,7 +25717,7 @@
           }
         ],
         "displayName": "Sources for Android 37.1",
-        "last-available-day": 20676,
+        "last-available-day": 20735,
         "license": "android-sdk-license",
         "name": "sources",
         "path": "sources/android-37.1",
@@ -25032,6 +25734,35 @@
           },
           "extension-level:2": "23"
         }
+      },
+      "37.2": {
+        "archives": [
+          {
+            "arch": "all",
+            "os": "all",
+            "sha1": "e17cbd52887605a077121571b49ec3730ed0534e",
+            "size": 54168823,
+            "url": "https://dl.google.com/android/repository/source-37.2_r01.zip"
+          }
+        ],
+        "displayName": "Sources for Android 37.2",
+        "last-available-day": 20735,
+        "license": "android-sdk-license",
+        "name": "sources",
+        "path": "sources/android-37.2",
+        "revision": "37.2",
+        "revision-details": {
+          "major:0": "1"
+        },
+        "type-details": {
+          "api-level:0": "37.2",
+          "base-extension:3": "true",
+          "codename:1": {},
+          "element-attributes": {
+            "xsi:type": "ns11:sourceDetailsType"
+          },
+          "extension-level:2": "24"
+        }
       }
     },
     "tools": {
diff --git a/pkgs/development/mobile/androidenv/update.rb b/pkgs/development/mobile/androidenv/update.rb
index 678d0d1dbdb5..6ad807a91c44 100755
--- a/pkgs/development/mobile/androidenv/update.rb
+++ b/pkgs/development/mobile/androidenv/update.rb
@@ -516,18 +516,6 @@ opts[:addons].each do |filename|
   merge result['extras'], extras
 end
 
-result['latest'] = {}
-result['packages'].each do |name, versions|
-  max_version = Gem::Version.new('0')
-  versions.each do |version, package|
-    if package['license'] == 'android-sdk-license' && Gem::Version.correct?(package['revision'])
-      package_version = Gem::Version.new(package['revision'])
-      max_version = package_version if package_version > max_version
-    end
-  end
-  result['latest'][name] = max_version.to_s
-end
-
 # As we keep the old packages in the repo JSON file, we should have
 # a strategy to remove them at some point!
 # So with this variable we claim it's okay to remove them from the
@@ -546,11 +534,19 @@ begin
                end
 
   if input_json != nil && !input_json.empty?
-    input = expire_records(JSON.parse(input_json), two_years_ago)
+    parsed_input = JSON.parse(input_json)
+    input = expire_records(parsed_input, two_years_ago)
 
     # Just create a new set of latest packages.
     prev_latest = input['latest'] || {}
     input['latest'] = {}
+
+    # Never expire the packages that the latest versions refer to,
+    # since compose-android-packages.nix resolves "latest" through them.
+    prev_latest.each do |name, version|
+      package = parsed_input.dig('packages', name, version)
+      input['packages'][name][version] = package if package
+    end
   end
 rescue JSON::ParserError => e
   STDERR.write(e.message)
@@ -562,7 +558,25 @@ fixup_result = fixup(result)
 # Regular installation of Android SDK would keep the previously installed packages even if they are not
 # in the uptodate XML files, so here we try to support this logic by keeping un-available packages,
 # therefore the old packages will work as long as the links are working on the Google servers.
-output = sort_recursively(merge(input, fixup_result))
+output = merge(input, fixup_result)
+
+# Compute the latest versions from the merged packages, so packages that are no longer
+# in the XML files (e.g. tools) keep a latest version until they expire.
+# Previous latest entries are always kept, since compose-android-packages.nix refers to them.
+output['latest'] = prev_latest.reject { |k, _| k == 'fingerprint' }
+output['packages'].each do |name, versions|
+  max_version = Gem::Version.new('0')
+  versions.each do |version, package|
+    if package['license'] == 'android-sdk-license' && Gem::Version.correct?(package['revision'])
+      package_version = Gem::Version.new(package['revision'])
+      max_version = package_version if package_version > max_version
+    end
+  end
+  next if max_version == Gem::Version.new('0') && !fixup_result['packages'].has_key?(name)
+  output['latest'][name] = max_version.to_s
+end
+
+output = sort_recursively(output)
 
 # Fingerprint the latest versions.
 fingerprint = Digest::SHA256.hexdigest(output['latest'].tap {_1.delete 'fingerprint'}.to_json)[0...16]
