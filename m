From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 1.15.0 -> 1.17.0
Date: Thu, 19 Feb 2026 06:15:48 +0000
Message-ID: <491987.patch.93fdb9870c15@nixpkgs.nixlore.dev>
In-Reply-To: <491987@nixpkgs.nixlore.dev>
References: <491987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491987/commits/93fdb9870c15fff424278952d6dd516c07fb6c1b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plezy/git-hashes.json   |   3 +-
 pkgs/by-name/pl/plezy/package.nix       |  57 +---
 pkgs/by-name/pl/plezy/pubspec.lock.json | 375 ++++++++----------------
 3 files changed, 140 insertions(+), 295 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/git-hashes.json b/pkgs/by-name/pl/plezy/git-hashes.json
index 4914eaff80c4..3d8d2ebb5da4 100644
--- a/pkgs/by-name/pl/plezy/git-hashes.json
+++ b/pkgs/by-name/pl/plezy/git-hashes.json
@@ -1,3 +1,4 @@
 {
-  "os_media_controls": "sha256-6aM7C9KuF7we//yMUQ0SZ8o+5KQ9EP5sjkzwdghM4EQ="
+  "os_media_controls": "sha256-6aM7C9KuF7we//yMUQ0SZ8o+5KQ9EP5sjkzwdghM4EQ=",
+  "wakelock_plus": "sha256-OOTRP8v5mUma3j+G+koWoAufxrynWFMMhCLecvd1MhE="
 }
diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index eea4b7a76557..32200def5b56 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -7,13 +7,10 @@
   libsecret,
   jsoncpp,
   mpv-unwrapped,
-  fetchzip,
-  stdenv,
-  libgbm,
-  libdrm,
   libass,
   keybinder3,
   ffmpeg,
+  sdl3,
   makeDesktopItem,
   copyDesktopItems,
   imagemagick,
@@ -23,28 +20,15 @@
   dart,
 }:
 
-let
-  libwebrtc = fetchzip {
-    url = "https://github.com/flutter-webrtc/flutter-webrtc/releases/download/v1.2.1/libwebrtc.zip";
-    hash = "sha256-i4LRG44f//SDIOl072yZavkYoTZdiydPZndeOm6/fBM=";
-    meta = {
-      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    };
-  };
-  libwebrtcRpath = lib.makeLibraryPath [
-    libgbm
-    libdrm
-  ];
-in
 flutter338.buildFlutterApplication rec {
   pname = "plezy";
-  version = "1.15.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-tFVaLfGANkcNYqwOJEQXQya52rMNMC4rJlqmrP7VhJ0=";
+    hash = "sha256-bJ/Qho6hkjbGOFUJj3J4XKk4Eq+3PU1VFGxik5ht16c=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
@@ -64,9 +48,15 @@ flutter338.buildFlutterApplication rec {
     libass
     keybinder3
     ffmpeg
+    sdl3
   ];
 
-  env.NIX_LDFLAGS = "-rpath-link ${libwebrtcRpath}";
+  postPatch = ''
+    # Avoid FetchContent download of SDL3 during build.
+    substituteInPlace linux/CMakeLists.txt \
+      --replace-fail "set(BUNDLE_SDL3 ON CACHE BOOL \"\" FORCE)" \
+                     "set(BUNDLE_SDL3 OFF CACHE BOOL \"\" FORCE)"
+  '';
 
   desktopItems = [
     (makeDesktopItem {
@@ -83,34 +73,7 @@ flutter338.buildFlutterApplication rec {
     })
   ];
 
-  customSourceBuilders = {
-    flutter_webrtc =
-      { version, src, ... }:
-      stdenv.mkDerivation {
-        pname = "flutter_webrtc";
-        inherit version src;
-        inherit (src) passthru;
-
-        postPatch = ''
-          substituteInPlace third_party/CMakeLists.txt \
-            --replace-fail "\''${CMAKE_CURRENT_LIST_DIR}/downloads/libwebrtc.zip" ${libwebrtc}
-          ln -s ${libwebrtc} third_party/libwebrtc
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          mkdir $out
-          cp -r ./* $out/
-
-          runHook postInstall
-        '';
-      };
-  };
-
   postInstall = ''
-    patchelf --add-rpath ${libwebrtcRpath} $out/app/plezy/lib/libwebrtc.so
-
     install -Dm644 assets/plezy.png $out/share/icons/hicolor/128x128/apps/plezy.png
     for size in 16 24 32 48 64 256 512; do
       mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index e2fe4a65595e..f379f6d5469b 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -4,31 +4,41 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "da0d9209ca76bde579f2da330aeb9df62b6319c834fa7baae052021b0462401f",
+        "sha256": "c209688d9f5a5f26b2fb47a188131a6fb9e876ae9e47af3737c0b4f58a93470d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "85.0.0"
+      "version": "91.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "974859dc0ff5f37bc4313244b3218c791810d03ab3470a579580279ba971a48d",
+        "sha256": "f51c8499b35f9b26820cfe914828a6a98a94efd5cc78b37bb7d03debae3a1d08",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.7.1"
+      "version": "8.4.1"
     },
     "analyzer_plugin": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer_plugin",
-        "sha256": "a5ab7590c27b779f3d4de67f31c4109dbe13dd7339f86461a6f2a8ab2594d8ce",
+        "sha256": "825071d553c4aef2252196d46a665fbd8e0cb06de07725f25d1b29bd18d65fff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.13.4"
+      "version": "0.13.6"
+    },
+    "android_intent_plus": {
+      "dependency": "direct main",
+      "description": {
+        "name": "android_intent_plus",
+        "sha256": "2329378af63f49b985cb2e110ac784d08374f1e2b1984be77ba9325b1c8cce11",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.3.1"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -70,6 +80,16 @@
       "source": "hosted",
       "version": "2.13.0"
     },
+    "background_downloader": {
+      "dependency": "direct main",
+      "description": {
+        "name": "background_downloader",
+        "sha256": "2ea5322fe836c0aaf96aefd29ef1936771c71927f687cf18168dcc119666a45f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.5.2"
+    },
     "boolean_selector": {
       "dependency": "transitive",
       "description": {
@@ -84,11 +104,11 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "51dc711996cbf609b90cbe5b335bbce83143875a9d58e4b5c6d3c4f684d3dda7",
+        "sha256": "7174c5d84b0fed00a1f5e7543597b35d67560465ae3d909f0889b8b20419d5e3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "3.0.1"
     },
     "build_config": {
       "dependency": "transitive",
@@ -114,31 +134,31 @@
       "dependency": "transitive",
       "description": {
         "name": "build_resolvers",
-        "sha256": "ee4257b3f20c0c90e72ed2b57ad637f694ccba48839a821e87db762548c22a62",
+        "sha256": "82730bf3d9043366ba8c02e4add05842a10739899520a6a22ddbd22d333bd5bb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "3.0.1"
     },
     "build_runner": {
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "382a4d649addbfb7ba71a3631df0ec6a45d5ab9b098638144faf27f02778eb53",
+        "sha256": "32c6b3d172f1f46b7c4df6bc4a47b8d88afb9e505dd4ace4af80b3c37e89832b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "2.6.1"
     },
     "build_runner_core": {
       "dependency": "transitive",
       "description": {
         "name": "build_runner_core",
-        "sha256": "85fbbb1036d576d966332a3f5ce83f2ce66a40bea1a94ad2d5fc29a19a0d3792",
+        "sha256": "4b188774b369104ad96c0e4ca2471e5162f0566ce277771b179bed5eabf2d048",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.1.2"
+      "version": "9.2.1"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -274,11 +294,11 @@
       "dependency": "direct main",
       "description": {
         "name": "connectivity_plus",
-        "sha256": "b5e72753cf63becce2c61fd04dfe0f1c430cc5278b53a1342dc5ad839eab29ec",
+        "sha256": "33bae12a398f841c6cda09d1064212957265869104c478e5ad51e2fb26c3973c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.1.5"
+      "version": "7.0.0"
     },
     "connectivity_plus_platform_interface": {
       "dependency": "transitive",
@@ -344,11 +364,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "dart_code_linter",
-        "sha256": "9456e0a7508b0d76be301dc2f73be37e601019e85c5f59e6a5cc460af90f7dcd",
+        "sha256": "1b53722d9933a5f5d4580acc29c7f16b1fde66d21d1ecf7bb2a811caf3a42b42",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.1"
+      "version": "3.2.1"
     },
     "dart_discord_presence": {
       "dependency": "direct main",
@@ -364,21 +384,11 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "8a0e5fba27e8ee025d2ffb4ee820b4e6e2cf5e4246a6b1a477eb66866947e0bb",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.1.1"
-    },
-    "dart_webrtc": {
-      "dependency": "transitive",
-      "description": {
-        "name": "dart_webrtc",
-        "sha256": "51bcda4ba5d7dd9e65a309244ce3ac0b58025e6e1f6d7442cee4cd02134ef65f",
+        "sha256": "a9c30492da18ff84efe2422ba2d319a89942d93e58eb0b73d32abe822ef54b7b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.0"
+      "version": "3.1.3"
     },
     "dbus": {
       "dependency": "transitive",
@@ -394,11 +404,11 @@
       "dependency": "direct main",
       "description": {
         "name": "device_info_plus",
-        "sha256": "98f28b42168cc509abc92f88518882fd58061ea372d7999aecc424345c7bff6a",
+        "sha256": "4df8babf73058181227e18b08e6ea3520cf5fc5d796888d33b7cb0f33f984b7c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "11.5.0"
+      "version": "12.3.0"
     },
     "device_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -444,11 +454,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "drift_dev",
-        "sha256": "68c138e884527d2bd61df2ade276c3a144df84d1adeb0ab8f3196b5afe021bd4",
+        "sha256": "4db0eeedc7e8bed117a9f22d867ab7a3a294300fed5c269aac90d0b3545967ca",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.28.0"
+      "version": "2.28.3"
     },
     "duration": {
       "dependency": "direct main",
@@ -460,16 +470,6 @@
       "source": "hosted",
       "version": "4.0.3"
     },
-    "events_emitter": {
-      "dependency": "transitive",
-      "description": {
-        "name": "events_emitter",
-        "sha256": "a075477bdf9c8c0c31bb7c7b7bdd357b4486c34f30163119f96de4e7f54abeff",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.2"
-    },
     "fake_async": {
       "dependency": "transitive",
       "description": {
@@ -504,11 +504,11 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "ab13ae8ef5580a411c458d6207b6774a6c237d77ac37011b13994879f68a8810",
+        "sha256": "57d9a1dd5063f85fa3107fb42d1faffda52fdc948cefd5fe5ea85267a5fc7343",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.7"
+      "version": "10.3.10"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -570,11 +570,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "flutter_lints",
-        "sha256": "5398f14efa795ffb7a33e9b6a08798b26a180edac4ad7db3f231e40f82ce11e1",
+        "sha256": "3105dc8492f6183fb076ccf1f351ac3d60564bff92e20bfc4af9cc1651f4e7e1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.0"
+      "version": "6.0.0"
     },
     "flutter_localizations": {
       "dependency": "transitive",
@@ -592,6 +592,16 @@
       "source": "hosted",
       "version": "2.0.33"
     },
+    "flutter_svg": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_svg",
+        "sha256": "87fbd7c534435b6c5d9d98b01e1fd527812b82e68ddd8bd35fc45ed0fa8f0a95",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.2.3"
+    },
     "flutter_test": {
       "dependency": "direct dev",
       "description": "flutter",
@@ -604,16 +614,6 @@
       "source": "sdk",
       "version": "0.0.0"
     },
-    "flutter_webrtc": {
-      "dependency": "direct overridden",
-      "description": {
-        "name": "flutter_webrtc",
-        "sha256": "71a38363a5b50603e405c275f30de2eb90f980b0cc94b0e1e9d8b9d6a6b03bf0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.2.1"
-    },
     "frontend_server_client": {
       "dependency": "transitive",
       "description": {
@@ -624,86 +624,6 @@
       "source": "hosted",
       "version": "4.0.0"
     },
-    "gamepads": {
-      "dependency": "direct main",
-      "description": {
-        "name": "gamepads",
-        "sha256": "3a8a35502f0b3d28ea55e2c6c42320583389c0514a2bdd92ba0440d0cadd628e",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.9"
-    },
-    "gamepads_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gamepads_android",
-        "sha256": "7913cd171ff06d5b588cb3e1dae64390c6e1352dd2999ff19a96d822eb7441fd",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.6"
-    },
-    "gamepads_darwin": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gamepads_darwin",
-        "sha256": "91250975ee196703816c55117502ec53ce4a1b881ca50dec1d0fbcb9fbb75eff",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.2+2"
-    },
-    "gamepads_ios": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gamepads_ios",
-        "sha256": "085459e2f677c18c4b15aee5dacc66e0b05491d4ed32bd3041c8328394e00d3a",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.3+1"
-    },
-    "gamepads_linux": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gamepads_linux",
-        "sha256": "f4c17915a84400d7f624aadb6371424ada596eedff2a25663121453e65917e0d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.1+3"
-    },
-    "gamepads_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gamepads_platform_interface",
-        "sha256": "ddab8677a4137d92e381b04cc97a8081ae4b75673dc0f24c846618d2b5226c4f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.2+1"
-    },
-    "gamepads_web": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gamepads_web",
-        "sha256": "4885a792f16de023c4975854ffe17ffccacb46beb1e78ac1ecde76fd10edcb22",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.0"
-    },
-    "gamepads_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gamepads_windows",
-        "sha256": "454320638b8ad73890530545a2f788d83a752471010edade0f00b1636c1b382d",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.4+1"
-    },
     "glob": {
       "dependency": "transitive",
       "description": {
@@ -724,56 +644,6 @@
       "source": "hosted",
       "version": "2.3.2"
     },
-    "hotkey_manager": {
-      "dependency": "direct main",
-      "description": {
-        "name": "hotkey_manager",
-        "sha256": "06f0655b76c8dd322fb7101dc615afbdbf39c3d3414df9e059c33892104479cd",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.3"
-    },
-    "hotkey_manager_linux": {
-      "dependency": "transitive",
-      "description": {
-        "name": "hotkey_manager_linux",
-        "sha256": "83676bda8210a3377bc6f1977f193bc1dbdd4c46f1bdd02875f44b6eff9a8473",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.0"
-    },
-    "hotkey_manager_macos": {
-      "dependency": "transitive",
-      "description": {
-        "name": "hotkey_manager_macos",
-        "sha256": "03b5967e64357b9ac05188ea4a5df6fe4ed4205762cb80aaccf8916ee1713c96",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.0"
-    },
-    "hotkey_manager_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "hotkey_manager_platform_interface",
-        "sha256": "98ffca25b8cc9081552902747b2942e3bc37855389a4218c9d50ca316b653b13",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.0"
-    },
-    "hotkey_manager_windows": {
-      "dependency": "transitive",
-      "description": {
-        "name": "hotkey_manager_windows",
-        "sha256": "0d03ced9fe563ed0b68f0a0e1b22c9ffe26eb8053cb960e401f68a4f070e0117",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.2.0"
-    },
     "html": {
       "dependency": "transitive",
       "description": {
@@ -864,26 +734,6 @@
       "source": "hosted",
       "version": "1.0.5"
     },
-    "js": {
-      "dependency": "transitive",
-      "description": {
-        "name": "js",
-        "sha256": "f2c445dce49627136094980615a031419f7f3eb393237e4ecd97ac15dea343f3",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.6.7"
-    },
-    "js_interop": {
-      "dependency": "transitive",
-      "description": {
-        "name": "js_interop",
-        "sha256": "7ec859c296958ccea34dc770504bd3ff4ae52fdd9e7eeb2bacc7081ad476a1f5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.0.1"
-    },
     "json_annotation": {
       "dependency": "direct main",
       "description": {
@@ -898,11 +748,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "json_serializable",
-        "sha256": "c50ef5fc083d5b5e12eef489503ba3bf5ccc899e487d691584699b4bdefeea8c",
+        "sha256": "c5b2ee75210a0f263c6c7b9eeea80553dbae96ea1bf57f02484e806a3ffdffa3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.9.5"
+      "version": "6.11.2"
     },
     "leak_tracker": {
       "dependency": "transitive",
@@ -938,11 +788,11 @@
       "dependency": "transitive",
       "description": {
         "name": "lints",
-        "sha256": "c35bb79562d980e9a453fc715854e1ed39e24e7d0297a880ef54e17f9874a9d7",
+        "sha256": "12f842a479589fea194fe5c5a3095abc7be0c1f2ddfa9a0e76aed1dbd26a87df",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.1"
+      "version": "6.1.0"
     },
     "logger": {
       "dependency": "direct main",
@@ -1014,6 +864,16 @@
       "source": "hosted",
       "version": "2.0.0"
     },
+    "mobile_scanner": {
+      "dependency": "direct main",
+      "description": {
+        "name": "mobile_scanner",
+        "sha256": "0b466a0a8a211b366c2e87f3345715faef9b6011c7147556ad22f37de6ba3173",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "6.0.11"
+    },
     "nested": {
       "dependency": "transitive",
       "description": {
@@ -1095,6 +955,16 @@
       "source": "hosted",
       "version": "1.9.1"
     },
+    "path_parsing": {
+      "dependency": "transitive",
+      "description": {
+        "name": "path_parsing",
+        "sha256": "883402936929eac138ee0a45da5b0f2c80f89913e6dc3bf77eb65b84b409c6ca",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
     "path_provider": {
       "dependency": "direct main",
       "description": {
@@ -1155,16 +1025,6 @@
       "source": "hosted",
       "version": "2.3.0"
     },
-    "peerdart": {
-      "dependency": "direct main",
-      "description": {
-        "name": "peerdart",
-        "sha256": "1d0db041d42194f42e57d8889d029fb8d107610bf1062b39f43f4651de547e3c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.5.6"
-    },
     "petitparser": {
       "dependency": "transitive",
       "description": {
@@ -1515,11 +1375,11 @@
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "35c8150ece9e8c8d263337a265153c3329667640850b9304861faea59fc98f6b",
+        "sha256": "7b19d6ba131c6eb98bfcbf8d56c1a7002eba438af2e7ae6f8398b2b0f4f381e3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "3.1.0"
     },
     "source_helper": {
       "dependency": "transitive",
@@ -1711,15 +1571,15 @@
       "source": "hosted",
       "version": "1.4.0"
     },
-    "uni_platform": {
-      "dependency": "transitive",
+    "universal_gamepad": {
+      "dependency": "direct main",
       "description": {
-        "name": "uni_platform",
-        "sha256": "e02213a7ee5352212412ca026afd41d269eb00d982faa552f419ffc2debfad84",
+        "name": "universal_gamepad",
+        "sha256": "fff36a78ac91986ec4ef6281e16df644f14b690a0c4978792e86055e0cc809ad",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.1.3"
+      "version": "1.1.0"
     },
     "url_launcher": {
       "dependency": "direct main",
@@ -1811,6 +1671,36 @@
       "source": "hosted",
       "version": "4.5.2"
     },
+    "vector_graphics": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vector_graphics",
+        "sha256": "a4f059dc26fc8295b5921376600a194c4ec7d55e72f2fe4c7d2831e103d461e6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.19"
+    },
+    "vector_graphics_codec": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vector_graphics_codec",
+        "sha256": "99fd9fbd34d9f9a32efd7b6a6aae14125d8237b10403b422a6a6dfeac2806146",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.13"
+    },
+    "vector_graphics_compiler": {
+      "dependency": "transitive",
+      "description": {
+        "name": "vector_graphics_compiler",
+        "sha256": "201e876b5d52753626af64b6359cd13ac6011b80728731428fd34bc840f71c9b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.20"
+    },
     "vector_math": {
       "dependency": "transitive",
       "description": {
@@ -1834,11 +1724,12 @@
     "wakelock_plus": {
       "dependency": "direct main",
       "description": {
-        "name": "wakelock_plus",
-        "sha256": "9296d40c9adbedaba95d1e704f4e0b434be446e2792948d0e4aa977048104228",
-        "url": "https://pub.dev"
+        "path": "wakelock_plus",
+        "ref": "HEAD",
+        "resolved-ref": "0085d705c80a961a4a5eeaa4ee8f723dcf4bc9b8",
+        "url": "https://github.com/edde746/wakelock_plus"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "1.4.0"
     },
     "wakelock_plus_platform_interface": {
@@ -1882,7 +1773,7 @@
       "version": "1.0.1"
     },
     "web_socket_channel": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "web_socket_channel",
         "sha256": "d645757fb0f4773d602444000a8131ff5d48c9e47adfe9772652dd1a4f2d45c8",
@@ -1891,16 +1782,6 @@
       "source": "hosted",
       "version": "3.0.3"
     },
-    "webrtc_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "webrtc_interface",
-        "sha256": "2e604a31703ad26781782fb14fa8a4ee621154ee2c513d2b9938e486fa695233",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.3.0"
-    },
     "win32": {
       "dependency": "transitive",
       "description": {
@@ -1925,11 +1806,11 @@
       "dependency": "direct main",
       "description": {
         "name": "window_manager",
-        "sha256": "732896e1416297c63c9e3fb95aea72d0355f61390263982a47fd519169dc5059",
+        "sha256": "7eb6d6c4164ec08e1bf978d6e733f3cebe792e2a23fb07cbca25c2872bfdbdcd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.3"
+      "version": "0.5.1"
     },
     "workmanager": {
       "dependency": "direct main",
@@ -2003,7 +1884,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.10.4 <4.0.0",
+    "dart": ">=3.10.7 <4.0.0",
     "flutter": ">=3.35.0"
   }
 }
