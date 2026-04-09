From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musicpod: 2.14.0 -> 2.16.0
Date: Thu, 09 Apr 2026 16:58:57 +0000
Message-ID: <508364.patch.221e219fbdb4@nixpkgs.nixlore.dev>
In-Reply-To: <508364@nixpkgs.nixlore.dev>
References: <508364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508364/commits/221e219fbdb4b120378cdde6a1e6f92da417be4c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musicpod/git-hashes.json   |  15 +-
 pkgs/by-name/mu/musicpod/package.nix       |  72 ++-
 pkgs/by-name/mu/musicpod/pubspec.lock.json | 643 +++++++++++++--------
 3 files changed, 467 insertions(+), 263 deletions(-)

diff --git a/pkgs/by-name/mu/musicpod/git-hashes.json b/pkgs/by-name/mu/musicpod/git-hashes.json
index 342d8dbac2f0..a320bad21c9c 100644
--- a/pkgs/by-name/mu/musicpod/git-hashes.json
+++ b/pkgs/by-name/mu/musicpod/git-hashes.json
@@ -1,7 +1,14 @@
 {
-  "audio_service_mpris": "sha256-QRZ4a3w4MZP8/A4yXzP4P9FPwEVNXlntmBwE8I+s2Kk=",
-  "media_kit": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
-  "media_kit_libs_video": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
-  "media_kit_video": "sha256-If5f1+mH8+A2loffIDNw5D6uLVBQNOZcFlXmuNA5u9o=",
+  "audio_service_mpris": "sha256-Jx+HBGLhmP+ZojCac3FPt31WPFoFbVmHZ5cw8VErow0=",
+  "audio_service_win": "sha256-MkZj8EmIe6WQmDFT+lBLdHTBLjLwh1YonZoZYPG4W7I=",
+  "media_kit": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_libs_android_video": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_libs_ios_video": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_libs_linux": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_libs_macos_video": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_libs_ohos": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_libs_video": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_libs_windows_video": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
+  "media_kit_video": "sha256-TCiQmgJfzENqt+kH6fkCX7ig9QKsl4Fiu0VW+eRD6oE=",
   "phoenix_theme": "sha256-TZBHJWUdxvlZJG5xWNuO7YfTZJ5ci8iNUsenEtgZluU="
 }
diff --git a/pkgs/by-name/mu/musicpod/package.nix b/pkgs/by-name/mu/musicpod/package.nix
index 8424846ca1f9..0f608d6830da 100644
--- a/pkgs/by-name/mu/musicpod/package.nix
+++ b/pkgs/by-name/mu/musicpod/package.nix
@@ -1,29 +1,78 @@
 {
   lib,
-  flutter335,
+  stdenv,
+  flutter341,
   fetchFromGitHub,
   alsa-lib,
+  mimalloc,
   mpv-unwrapped,
   libass,
   libnotify,
   pulseaudio,
-  musicpod,
   runCommand,
   _experimental-update-script-combinators,
-  yq,
+  yq-go,
   nix-update-script,
   dart,
 }:
 
-flutter335.buildFlutterApplication rec {
+flutter341.buildFlutterApplication (finalAttrs: {
   pname = "musicpod";
-  version = "2.14.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "ubuntu-flutter-community";
     repo = "musicpod";
-    tag = "v${version}";
-    hash = "sha256-AUggxf6qveyLiEhXeA9orVzy03bl6eBHHEh15zZQ0wE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-riBBJXeSsCi3i0+aKnGElIbhQdvkpvIqMdu4FB3veFU=";
+  };
+
+  customSourceBuilders = {
+    # unofficial media_kit_libs_linux
+    media_kit_libs_linux =
+      { version, src, ... }:
+      stdenv.mkDerivation {
+        pname = "media_kit_libs_linux";
+        inherit version src;
+        inherit (src) passthru;
+
+        postPatch = ''
+          sed -i '/set(MIMALLOC "mimalloc-/,/add_custom_target/d' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
+          sed -i '/set(PLUGIN_NAME "media_kit_libs_linux_plugin")/i add_custom_target("MIMALLOC_TARGET" ALL DEPENDS ${mimalloc}/lib/mimalloc.o)' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
+        '';
+
+        installPhase = ''
+          runHook preInstall
+
+          cp --recursive . "$out"
+
+          runHook postInstall
+        '';
+      };
+    # unofficial media_kit_video
+    media_kit_video =
+      { version, src, ... }:
+      stdenv.mkDerivation {
+        pname = "media_kit_video";
+        inherit version src;
+        inherit (src) passthru;
+
+        postPatch = ''
+          sed -i '/if(ARCH_NAME STREQUAL "x86_64")/,/if(MEDIA_KIT_LIBS_AVAILABLE)/{ /if(MEDIA_KIT_LIBS_AVAILABLE)/!d; /set(LIBMPV_ZIP_URL/d }' media_kit_video/linux/CMakeLists.txt
+          sed -i '/if(MEDIA_KIT_LIBS_AVAILABLE)/i \
+            set(LIBMPV_UNZIP_DIR "${mpv-unwrapped}/lib")\n\
+            set(LIBMPV_PATH "${mpv-unwrapped}/lib")\n\
+            set(LIBMPV_HEADER_UNZIP_DIR "${mpv-unwrapped.dev}/include/mpv")' media_kit_video/linux/CMakeLists.txt
+        '';
+
+        installPhase = ''
+          runHook preInstall
+
+          cp --recursive . "$out"
+
+          runHook postInstall
+        '';
+      };
   };
 
   postPatch = ''
@@ -45,6 +94,7 @@ flutter335.buildFlutterApplication rec {
   runtimeDependencies = [ pulseaudio ];
 
   postInstall = ''
+    ln --symbolic --no-dereference --force ${mpv-unwrapped}/lib/libmpv.so.2 $out/app/$pname/lib/libmpv.so.2
     install -Dm644 snap/gui/musicpod.desktop -t $out/share/applications
     install -Dm644 snap/gui/musicpod.png -t $out/share/icons/hicolor/256x256/apps
   '';
@@ -53,11 +103,11 @@ flutter335.buildFlutterApplication rec {
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          nativeBuildInputs = [ yq ];
-          inherit (musicpod) src;
+          nativeBuildInputs = [ yq-go ];
+          inherit (finalAttrs) src;
         }
         ''
-          cat $src/pubspec.lock | yq > $out
+          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
         '';
     updateScript = _experimental-update-script-combinators.sequence [
       (nix-update-script { })
@@ -88,4 +138,4 @@ flutter335.buildFlutterApplication rec {
     maintainers = with lib.maintainers; [ aleksana ];
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/mu/musicpod/pubspec.lock.json b/pkgs/by-name/mu/musicpod/pubspec.lock.json
index 45430dc116e1..f73f5d942fa7 100644
--- a/pkgs/by-name/mu/musicpod/pubspec.lock.json
+++ b/pkgs/by-name/mu/musicpod/pubspec.lock.json
@@ -4,21 +4,21 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "c209688d9f5a5f26b2fb47a188131a6fb9e876ae9e47af3737c0b4f58a93470d",
+        "sha256": "8d7ff3948166b8ec5da0fbb5962000926b8e02f2ed9b3e51d1738905fbd4c98d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "91.0.0"
+      "version": "93.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "a40a0cee526a7e1f387c6847bd8a5ccbf510a75952ef8a28338e989558072cb0",
+        "sha256": "de7148ed2fcec579b19f122c1800933dfa028f6d9fd38a152b04b1516cec120b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.4.0"
+      "version": "10.0.1"
     },
     "animated_vector": {
       "dependency": "transitive",
@@ -40,15 +40,25 @@
       "source": "hosted",
       "version": "0.2.2"
     },
+    "ansicolor": {
+      "dependency": "transitive",
+      "description": {
+        "name": "ansicolor",
+        "sha256": "50e982d500bc863e1d703448afdbf9e5a72eb48840a4f766fa361ffd6877055f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.3"
+    },
     "archive": {
       "dependency": "transitive",
       "description": {
         "name": "archive",
-        "sha256": "2fde1607386ab523f7a36bb3e7edb43bd58e6edaf2ffb29d8a6d578b297fdbbd",
+        "sha256": "a96e8b390886ee8abb49b7bd3ac8df6f451c621619f52a26e815fdcf568959ff",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.7"
+      "version": "4.0.9"
     },
     "args": {
       "dependency": "transitive",
@@ -104,12 +114,12 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "ad6f743b73e320670449026fa1852d9978438bb9",
-        "resolved-ref": "ad6f743b73e320670449026fa1852d9978438bb9",
+        "ref": "6756580bf0fde617d63a95f319e01a36d8a22615",
+        "resolved-ref": "6756580bf0fde617d63a95f319e01a36d8a22615",
         "url": "https://github.com/Feichtmeier/audio-service-mpris"
       },
       "source": "git",
-      "version": "0.1.3"
+      "version": "0.2.0"
     },
     "audio_service_platform_interface": {
       "dependency": "transitive",
@@ -131,6 +141,17 @@
       "source": "hosted",
       "version": "0.1.4"
     },
+    "audio_service_win": {
+      "dependency": "direct main",
+      "description": {
+        "path": ".",
+        "ref": "fd21672b0083a5745ad1aa79fd5b0ae2033a942a",
+        "resolved-ref": "fd21672b0083a5745ad1aa79fd5b0ae2033a942a",
+        "url": "https://github.com/AfalpHy/audio_service_win.git"
+      },
+      "source": "git",
+      "version": "0.0.2"
+    },
     "audio_session": {
       "dependency": "transitive",
       "description": {
@@ -151,6 +172,16 @@
       "source": "hosted",
       "version": "5.8.2"
     },
+    "beautiful_soup_dart": {
+      "dependency": "transitive",
+      "description": {
+        "name": "beautiful_soup_dart",
+        "sha256": "57e23946c85776dd9515a4e9a14263fff37dbedbd559bc4412bf565886e12b10",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.3.0"
+    },
     "blur": {
       "dependency": "direct main",
       "description": {
@@ -175,21 +206,11 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "dfb67ccc9a78c642193e0c2d94cb9e48c2c818b3178a86097d644acdcde6a8d9",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.0.2"
-    },
-    "build_cli_annotations": {
-      "dependency": "transitive",
-      "description": {
-        "name": "build_cli_annotations",
-        "sha256": "e563c2e01de8974566a1998410d3f6f03521788160a02503b0b1f1a46c7b3d95",
+        "sha256": "275bf6bb2a00a9852c28d4e0b410da1d833a734d57d39d44f94bfc895a484ec3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "4.0.4"
     },
     "build_config": {
       "dependency": "transitive",
@@ -205,21 +226,21 @@
       "dependency": "transitive",
       "description": {
         "name": "build_daemon",
-        "sha256": "8e928697a82be082206edb0b9c99c5a4ad6bc31c9e9b8b2f291ae65cd4a25daa",
+        "sha256": "bf05f6e12cfea92d3c09308d7bcdab1906cd8a179b023269eed00c071004b957",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.4"
+      "version": "4.1.1"
     },
     "build_runner": {
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "4e54dbeefdc70691ba80b3bce3976af63b5425c8c07dface348dfee664a0edc1",
+        "sha256": "39ad4ca8a2876779737c60e4228b4bcd35d4352ef7e14e47514093edc012c734",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.9.0"
+      "version": "2.11.1"
     },
     "built_collection": {
       "dependency": "transitive",
@@ -235,11 +256,11 @@
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "a30f0a0e38671e89a492c44d005b5545b830a961575bbd8336d42869ff71066d",
+        "sha256": "6ae8a6435a8c6520c7077b107e77f1fb4ba7009633259a4d49a8afd8e7efc5e9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.12.0"
+      "version": "8.12.4"
     },
     "cached_network_image": {
       "dependency": "direct main",
@@ -301,6 +322,16 @@
       "source": "hosted",
       "version": "2.0.4"
     },
+    "chinese_font_library": {
+      "dependency": "direct main",
+      "description": {
+        "name": "chinese_font_library",
+        "sha256": "f6c18eb58c1514a95e4ed9a7e2f6702be1333b67e4226976b333e5918021c1df",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.0"
+    },
     "cli_util": {
       "dependency": "transitive",
       "description": {
@@ -321,15 +352,25 @@
       "source": "hosted",
       "version": "1.1.2"
     },
+    "code_assets": {
+      "dependency": "transitive",
+      "description": {
+        "name": "code_assets",
+        "sha256": "83ccdaa064c980b5596c35dd64a8d3ecc68620174ab9b90b6343b753aa721687",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
     "code_builder": {
       "dependency": "transitive",
       "description": {
         "name": "code_builder",
-        "sha256": "11654819532ba94c34de52ff5feb52bd81cba1de00ef2ed622fd50295f9d4243",
+        "sha256": "6a6cab2ba4680d6423f34a9b972a4c9a94ebe1b62ecec4e1a1f2cba91fd1319d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.11.0"
+      "version": "4.11.1"
     },
     "collection": {
       "dependency": "direct main",
@@ -341,8 +382,18 @@
       "source": "hosted",
       "version": "1.19.1"
     },
+    "command_it": {
+      "dependency": "transitive",
+      "description": {
+        "name": "command_it",
+        "sha256": "5f5ba373592f8800a624cea45d78f6f5e73279841cb5bd5d2497a7881f0ed255",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.5.1"
+    },
     "connectivity_plus": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "connectivity_plus",
         "sha256": "33bae12a398f841c6cda09d1064212957265869104c478e5ad51e2fb26c3973c",
@@ -375,21 +426,21 @@
       "dependency": "transitive",
       "description": {
         "name": "cross_file",
-        "sha256": "7caf6a750a0c04effbb52a676dce9a4a592e10ad35c34d6d2d0e4811160d5670",
+        "sha256": "28bb3ae56f117b5aec029d702a90f57d285cd975c3c5c281eaca38dbc47c5937",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.4+2"
+      "version": "0.3.5+2"
     },
     "crypto": {
       "dependency": "transitive",
       "description": {
         "name": "crypto",
-        "sha256": "1e445881f28f22d6140f181e07737b22f1e099a5e1ff94b0af2f9e4a463f4855",
+        "sha256": "c8ea0233063ba03258fbcf2ca4d6dadfefe14f02fab57702265467a19f27fadf",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.6"
+      "version": "3.0.7"
     },
     "csslib": {
       "dependency": "transitive",
@@ -415,21 +466,21 @@
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "c87dfe3d56f183ffe9106a18aebc6db431fc7c98c31a54b952a77f3d54a85697",
+        "sha256": "6f6b30cba0301e7b38f32bdc9a6bdae6f5921a55f0a1eb9450e1e6515645dbb2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.2"
+      "version": "3.1.6"
     },
     "dbus": {
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "79e0c23480ff85dc68de79e2cd6334add97e48f7f4865d17686dd6ea81a47e8c",
+        "sha256": "d0c98dcd4f5169878b6cf8f6e0a52403a9dff371a3e2f019697accbf6f44a270",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.7.12"
     },
     "device_info_plus": {
       "dependency": "transitive",
@@ -455,11 +506,11 @@
       "dependency": "direct main",
       "description": {
         "name": "dio",
-        "sha256": "d90ee57923d1828ac14e492ca49440f65477f4bb1263575900be731a3dac66a9",
+        "sha256": "b9d46faecab38fc8cc286f80bc4d61a3bb5d4ac49e51ed877b4d6706efe57b25",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.9.0"
+      "version": "5.9.1"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
@@ -475,11 +526,11 @@
       "dependency": "transitive",
       "description": {
         "name": "equatable",
-        "sha256": "567c64b3cb4cf82397aac55f4f0cbd3ca20d77c6c03bedbc4ceaddc08904aef7",
+        "sha256": "3e0141505477fd8ad55d6eb4e7776d3fe8430be8e497ccb1521370c3f21a3e2b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.7"
+      "version": "2.0.8"
     },
     "fake_async": {
       "dependency": "transitive",
@@ -495,11 +546,11 @@
       "dependency": "transitive",
       "description": {
         "name": "ffi",
-        "sha256": "289279317b4b16eb2bb7e271abccd4bf84ec9bdcbe999e278a94b804f5630418",
+        "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.4"
+      "version": "2.2.0"
     },
     "file": {
       "dependency": "direct main",
@@ -515,71 +566,71 @@
       "dependency": "direct main",
       "description": {
         "name": "file_picker",
-        "sha256": "f2d9f173c2c14635cc0e9b14c143c49ef30b4934e8d1d274d6206fcb0086a06f",
+        "sha256": "57d9a1dd5063f85fa3107fb42d1faffda52fdc948cefd5fe5ea85267a5fc7343",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.3.3"
+      "version": "10.3.10"
     },
     "file_selector": {
       "dependency": "direct main",
       "description": {
         "name": "file_selector",
-        "sha256": "5f1d15a7f17115038f433d1b0ea57513cc9e29a9d5338d166cb0bef3fa90a7a0",
+        "sha256": "bd15e43e9268db636b53eeaca9f56324d1622af30e5c34d6e267649758c84d9a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.4"
+      "version": "1.1.0"
     },
     "file_selector_android": {
       "dependency": "transitive",
       "description": {
         "name": "file_selector_android",
-        "sha256": "2db9a2d05f66b49a3b45c4a7c2f040dd5fcd457ca30f39df7cdcf80b8cd7f2d4",
+        "sha256": "51e8fd0446de75e4b62c065b76db2210c704562d072339d333bd89c57a7f8a7c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.2+1"
+      "version": "0.5.2+4"
     },
     "file_selector_ios": {
       "dependency": "transitive",
       "description": {
         "name": "file_selector_ios",
-        "sha256": "fe9f52123af16bba4ad65bd7e03defbbb4b172a38a8e6aaa2a869a0c56a5f5fb",
+        "sha256": "e2ecf2885c121691ce13b60db3508f53c01f869fb6e8dc5c1cfa771e4c46aeca",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.3+2"
+      "version": "0.5.3+5"
     },
     "file_selector_linux": {
       "dependency": "direct main",
       "description": {
         "name": "file_selector_linux",
-        "sha256": "54cbbd957e1156d29548c7d9b9ec0c0ebb6de0a90452198683a7d23aed617a33",
+        "sha256": "2567f398e06ac72dcf2e98a0c95df2a9edd03c2c2e0cacd4780f20cdf56263a0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.3+2"
+      "version": "0.9.4"
     },
     "file_selector_macos": {
       "dependency": "transitive",
       "description": {
         "name": "file_selector_macos",
-        "sha256": "19124ff4a3d8864fdc62072b6a2ef6c222d55a3404fe14893a3c02744907b60c",
+        "sha256": "5e0bbe9c312416f1787a68259ea1505b52f258c587f12920422671807c4d618a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.4+4"
+      "version": "0.9.5"
     },
     "file_selector_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "file_selector_platform_interface",
-        "sha256": "a3994c26f10378a039faa11de174d7b78eb8f79e4dd0af2a451410c1a5c3f66b",
+        "sha256": "35e0bd61ebcdb91a3505813b055b09b79dfdc7d0aee9c09a7ba59ae4bb13dc85",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.2"
+      "version": "2.7.0"
     },
     "file_selector_web": {
       "dependency": "transitive",
@@ -595,11 +646,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_windows",
-        "sha256": "320fcfb6f33caa90f0b58380489fc5ac05d99ee94b61aa96ec2bff0ba81d3c2b",
+        "sha256": "62197474ae75893a62df75939c777763d39c2bc5f73ce5b88497208bc269abfd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.3+4"
+      "version": "0.9.3+5"
     },
     "fixnum": {
       "dependency": "transitive",
@@ -615,21 +666,21 @@
       "dependency": "direct main",
       "description": {
         "name": "flex_color_picker",
-        "sha256": "8f753a1a026a13ea5cc5eddbae3ceb886f2537569ab2e5208efb1e3bb5af72ff",
+        "sha256": "a0979dd61f21b634717b98eb4ceaed2bfe009fe020ce8597aaf164b9eeb57aaa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.7.1"
+      "version": "3.8.0"
     },
     "flex_seed_scheme": {
       "dependency": "transitive",
       "description": {
         "name": "flex_seed_scheme",
-        "sha256": "b06d8b367b84cbf7ca5c5603c858fa5edae88486c4e4da79ac1044d73b6c62ec",
+        "sha256": "a3183753bbcfc3af106224bff3ab3e1844b73f58062136b7499919f49f3667e7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.5.1"
+      "version": "4.0.1"
     },
     "flutter": {
       "dependency": "direct main",
@@ -647,15 +698,15 @@
       "source": "hosted",
       "version": "3.4.1"
     },
-    "flutter_discord_rpc": {
+    "flutter_it": {
       "dependency": "direct main",
       "description": {
-        "name": "flutter_discord_rpc",
-        "sha256": "7ee12a3ff928e85e5e0a60c7c23417a2f1f4e604e4983fc0789ff6562fb15f2b",
+        "name": "flutter_it",
+        "sha256": "659c69a09b8c82aeef4140dce63d0c1489a548cf315bb63016c6b0f4551017f6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.0"
+      "version": "2.1.2"
     },
     "flutter_launcher_icons": {
       "dependency": "direct dev",
@@ -697,21 +748,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_plugin_android_lifecycle",
-        "sha256": "306f0596590e077338312f38837f595c04f28d6cdeeac392d3d74df2f0003687",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.0.32"
-    },
-    "flutter_rust_bridge": {
-      "dependency": "transitive",
-      "description": {
-        "name": "flutter_rust_bridge",
-        "sha256": "37ef40bc6f863652e865f0b2563ea07f0d3c58d8efad803cc01933a4b2ee067e",
+        "sha256": "ee8068e0e1cd16c4a82714119918efdeed33b3ba7772c54b5d094ab53f9b7fd1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.11.1"
+      "version": "2.0.33"
     },
     "flutter_staggered_grid_view": {
       "dependency": "transitive",
@@ -755,15 +796,15 @@
       "source": "hosted",
       "version": "0.17.0"
     },
-    "functional_listener": {
+    "frontend_server_client": {
       "dependency": "transitive",
       "description": {
-        "name": "functional_listener",
-        "sha256": "c096db771b4ce7ba0f886cc4a761044b11e8276a7bc24cfc812dc4b2bc6f5b16",
+        "name": "frontend_server_client",
+        "sha256": "f64a0333a82f30b0cca061bc3d143813a486dc086b574bfb233b7c1372427694",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.0"
+      "version": "4.0.0"
     },
     "future_loading_dialog": {
       "dependency": "direct main",
@@ -775,15 +816,25 @@
       "source": "hosted",
       "version": "0.3.0"
     },
+    "genius_lyrics": {
+      "dependency": "direct main",
+      "description": {
+        "name": "genius_lyrics",
+        "sha256": "e03b1219810a8281533904b57d9b15dfadf7cdafe223576161383652d62d633e",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
     "get_it": {
       "dependency": "transitive",
       "description": {
         "name": "get_it",
-        "sha256": "a4292e7cf67193f8e7c1258203104eb2a51ec8b3a04baa14695f4064c144297b",
+        "sha256": "568d62f0e68666fb5d95519743b3c24a34c7f19d834b0658c46e26d778461f66",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.2.0"
+      "version": "9.2.1"
     },
     "github": {
       "dependency": "direct main",
@@ -839,11 +890,31 @@
       "dependency": "direct main",
       "description": {
         "name": "handy_window",
-        "sha256": "56b813e58a68b0ee2ab22051400b8b1f1b5cfe88b8cd32288623defb3926245a",
+        "sha256": "06cc2747607022dbcea54b9b863db0962d34d606f998831a9b05a551c5184462",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.4.0"
+      "version": "0.4.2"
+    },
+    "hooks": {
+      "dependency": "transitive",
+      "description": {
+        "name": "hooks",
+        "sha256": "7a08a0d684cb3b8fb604b78455d5d352f502b68079f7b80b831c62220ab0a4f6",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.1"
+    },
+    "hotreloader": {
+      "dependency": "transitive",
+      "description": {
+        "name": "hotreloader",
+        "sha256": "bc167a1163807b03bada490bfe2df25b0d744df359227880220a5cbd04e5734b",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.3.0"
     },
     "html": {
       "dependency": "transitive",
@@ -859,11 +930,11 @@
       "dependency": "transitive",
       "description": {
         "name": "http",
-        "sha256": "bb2ce4590bc2667c96f318d68cac1b5a7987ec819351d32b1c987239a815e007",
+        "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.0"
+      "version": "1.6.0"
     },
     "http_multi_server": {
       "dependency": "transitive",
@@ -889,11 +960,41 @@
       "dependency": "transitive",
       "description": {
         "name": "image",
-        "sha256": "4e973fcf4caae1a4be2fa0a13157aa38a8f9cb049db6529aa00b4d71abc4d928",
+        "sha256": "f9881ff4998044947ec38d098bc7c8316ae1186fa786eddffdb867b9bc94dfce",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.8.0"
+    },
+    "injectable": {
+      "dependency": "direct main",
+      "description": {
+        "name": "injectable",
+        "sha256": "32b36a9d87f18662bee0b1951b81f47a01f2bf28cd6ea94f60bc5453c7bf598c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.7.1+4"
+    },
+    "injectable_generator": {
+      "dependency": "direct main",
+      "description": {
+        "name": "injectable_generator",
+        "sha256": "fcc0d1edcef2c863dec846b0dec27cb2390d9e9b62e61da5cfc2b9a06b9533c2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.4"
+      "version": "2.12.1"
+    },
+    "internet_connection_checker_plus": {
+      "dependency": "direct main",
+      "description": {
+        "name": "internet_connection_checker_plus",
+        "sha256": "ef43530f24de6309f99802358f8a543ea1f2babc153effc84a75133751716892",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.9.1+2"
     },
     "intl": {
       "dependency": "direct main",
@@ -949,11 +1050,11 @@
       "dependency": "transitive",
       "description": {
         "name": "json_annotation",
-        "sha256": "1ce844379ca14835a50d2f019a3099f419082cfdd231cd86a142af94dd5c6bb1",
+        "sha256": "cb09e7dac6210041fad964ed7fbee004f14258b4eca4040f72d1234062ace4c8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.9.0"
+      "version": "4.11.0"
     },
     "lastfm": {
       "dependency": "direct main",
@@ -995,25 +1096,35 @@
       "source": "hosted",
       "version": "3.0.2"
     },
+    "lean_builder": {
+      "dependency": "transitive",
+      "description": {
+        "name": "lean_builder",
+        "sha256": "ee4117b03e93a4eb83e1a78c8e7a1dc22188d43bb142309982be48673a1b3a53",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.1.7"
+    },
     "lints": {
       "dependency": "transitive",
       "description": {
         "name": "lints",
-        "sha256": "a5e2b223cb7c9c8efdc663ef484fdd95bb243bff242ef5b13e26883547fce9a0",
+        "sha256": "12f842a479589fea194fe5c5a3095abc7be0c1f2ddfa9a0e76aed1dbd26a87df",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.0"
+      "version": "6.1.0"
     },
     "listen_it": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "listen_it",
-        "sha256": "dca2c41f8b2b133352bc439f7cf7b8a8c61d5f4c6de60fe13dbd2f1002f8a972",
+        "sha256": "4cfc307e943a25c7b500d173523dcebe966b0a323eaa07bd3769f563af19f065",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.0.0"
+      "version": "5.3.5"
     },
     "listenbrainz_dart": {
       "dependency": "direct main",
@@ -1109,94 +1220,110 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "d310049f24196250d876efb02b9ff56fa9ef5068",
-        "resolved-ref": "d310049f24196250d876efb02b9ff56fa9ef5068",
-        "url": "https://github.com/media-kit/media-kit"
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
-      "version": "1.2.1"
+      "version": "1.1.11"
     },
     "media_kit_libs_android_video": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "media_kit_libs_android_video",
-        "sha256": "3f6274e5ab2de512c286a25c327288601ee445ed8ac319e0ef0b66148bd8f76c",
-        "url": "https://pub.dev"
+        "path": "libs/android/media_kit_libs_android_video",
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
-      "source": "hosted",
-      "version": "1.3.8"
+      "source": "git",
+      "version": "1.3.6"
     },
     "media_kit_libs_ios_video": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "media_kit_libs_ios_video",
-        "sha256": "b5382994eb37a4564c368386c154ad70ba0cc78dacdd3fb0cd9f30db6d837991",
-        "url": "https://pub.dev"
+        "path": "libs/ios/media_kit_libs_ios_video",
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "1.1.4"
     },
     "media_kit_libs_linux": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "media_kit_libs_linux",
-        "sha256": "2b473399a49ec94452c4d4ae51cfc0f6585074398d74216092bf3d54aac37ecf",
-        "url": "https://pub.dev"
+        "path": "libs/linux/media_kit_libs_linux",
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
-      "source": "hosted",
-      "version": "1.2.1"
+      "source": "git",
+      "version": "1.1.3"
     },
     "media_kit_libs_macos_video": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "media_kit_libs_macos_video",
-        "sha256": "f26aa1452b665df288e360393758f84b911f70ffb3878032e1aabba23aa1032d",
-        "url": "https://pub.dev"
+        "path": "libs/macos/media_kit_libs_macos_video",
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "1.1.4"
     },
+    "media_kit_libs_ohos": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": "libs/ohos/media_kit_libs_ohos",
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
+      },
+      "source": "git",
+      "version": "1.0.0"
+    },
     "media_kit_libs_video": {
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "d310049f24196250d876efb02b9ff56fa9ef5068",
-        "resolved-ref": "d310049f24196250d876efb02b9ff56fa9ef5068",
-        "url": "https://github.com/media-kit/media-kit"
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
-      "version": "1.0.7"
+      "version": "1.0.5"
     },
     "media_kit_libs_windows_video": {
-      "dependency": "transitive",
+      "dependency": "direct overridden",
       "description": {
-        "name": "media_kit_libs_windows_video",
-        "sha256": "dff76da2778729ab650229e6b4ec6ec111eb5151431002cbd7ea304ff1f112ab",
-        "url": "https://pub.dev"
+        "path": "libs/windows/media_kit_libs_windows_video",
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
-      "source": "hosted",
-      "version": "1.0.11"
+      "source": "git",
+      "version": "1.0.10"
     },
     "media_kit_video": {
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "d310049f24196250d876efb02b9ff56fa9ef5068",
-        "resolved-ref": "d310049f24196250d876efb02b9ff56fa9ef5068",
-        "url": "https://github.com/media-kit/media-kit"
+        "ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "resolved-ref": "7d1e3f8116abce740bdf83dc5e85f37e89436db5",
+        "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
-      "version": "1.3.1"
+      "version": "1.2.5"
     },
     "meta": {
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "e3641ec5d63ebf0d9b41bd43201a66e3fc79a65db5f61fc181f04cd27aab950c",
+        "sha256": "23f08335362185a5ea2ad3a4e597f1375e78bce8a040df5c600c8d3552ef2394",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.16.0"
+      "version": "1.17.0"
     },
     "mime": {
       "dependency": "direct main",
@@ -1212,11 +1339,21 @@
       "dependency": "direct main",
       "description": {
         "name": "mockito",
-        "sha256": "4feb43bc4eb6c03e832f5fcd637d1abb44b98f9cfa245c58e27382f58859f8f6",
+        "sha256": "a45d1aa065b796922db7b9e7e7e45f921aed17adf3a8318a1f47097e7e695566",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.5.1"
+      "version": "5.6.3"
+    },
+    "native_toolchain_c": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_toolchain_c",
+        "sha256": "89e83885ba09da5fdf2cdacc8002a712ca238c28b7f717910b34bcd27b0d03ac",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.17.4"
     },
     "nm": {
       "dependency": "transitive",
@@ -1228,6 +1365,16 @@
       "source": "hosted",
       "version": "0.5.0"
     },
+    "objective_c": {
+      "dependency": "transitive",
+      "description": {
+        "name": "objective_c",
+        "sha256": "100a1c87616ab6ed41ec263b083c0ef3261ee6cd1dc3b0f35f8ddfa4f996fe52",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.3.0"
+    },
     "octo_image": {
       "dependency": "transitive",
       "description": {
@@ -1262,11 +1409,11 @@
       "dependency": "direct main",
       "description": {
         "name": "package_info_plus",
-        "sha256": "f69da0d3189a4b4ceaeb1a3defb0f329b3b352517f52bed4290f83d4f06bc08d",
+        "sha256": "16eee997588c60225bda0488b6dcfac69280a6b7a3cf02c741895dd370a02968",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.0.0"
+      "version": "8.3.1"
     },
     "package_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -1312,21 +1459,21 @@
       "dependency": "transitive",
       "description": {
         "name": "path_provider_android",
-        "sha256": "e122c5ea805bb6773bb12ce667611265980940145be920cd09a4b0ec0285cb16",
+        "sha256": "f2c65e21139ce2c3dad46922be8272bb5963516045659e71bb16e151c93b580e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.20"
+      "version": "2.2.22"
     },
     "path_provider_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "path_provider_foundation",
-        "sha256": "16eef174aacb07e09c351502740fa6254c165757638eba1e9116b0a781201bbd",
+        "sha256": "2a376b7d6392d80cd3705782d2caa734ca4727776db0b6ec36ef3f1855197699",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.2"
+      "version": "2.6.0"
     },
     "path_provider_linux": {
       "dependency": "transitive",
@@ -1422,11 +1569,11 @@
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "1a97266a94f7350d30ae522c0af07890c70b8e62c71e8e3920d1db4d23c057d1",
+        "sha256": "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.1"
+      "version": "7.0.2"
     },
     "phoenix_theme": {
       "dependency": "direct main",
@@ -1493,11 +1640,11 @@
       "dependency": "direct main",
       "description": {
         "name": "podcast_search",
-        "sha256": "9032b196770bbd9c2d62463a5e17b56c71a587f32c6254d8fa30ac3bdac40552",
+        "sha256": "0f3da74f2617e2913f3f0088f5d3758bc5a4b5cf0afb83525d46b4701d97da4f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.7.14"
     },
     "pointycastle": {
       "dependency": "transitive",
@@ -1523,11 +1670,11 @@
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "6323a5b0fa688b6a010df4905a56b00181479e6d10534cecfecede2aa55add61",
+        "sha256": "185ef7606574f789b40f289c233efa52e96dead518aed988e040a10737febb07",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.3"
+      "version": "6.5.0"
     },
     "pub_semver": {
       "dependency": "transitive",
@@ -1549,6 +1696,16 @@
       "source": "hosted",
       "version": "1.5.0"
     },
+    "quiver": {
+      "dependency": "transitive",
+      "description": {
+        "name": "quiver",
+        "sha256": "ea0b925899e64ecdfbf9c7becb60d5b50e706ade44a85b2363be2a22d88117d2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.2.2"
+    },
     "radio_browser_api": {
       "dependency": "direct main",
       "description": {
@@ -1559,6 +1716,16 @@
       "source": "hosted",
       "version": "2.0.0+1"
     },
+    "recase": {
+      "dependency": "transitive",
+      "description": {
+        "name": "recase",
+        "sha256": "e4eb4ec2dcdee52dcf99cb4ceabaffc631d7424ee55e56f280bc039737f89213",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.0"
+    },
     "reorderableitemsview": {
       "dependency": "direct main",
       "description": {
@@ -1573,11 +1740,11 @@
       "dependency": "transitive",
       "description": {
         "name": "rss_dart",
-        "sha256": "562f6740fb133e5349eddbf733b65fb8ddeee220040ac964aad23bc891f4fb15",
+        "sha256": "09c0123427e9557d74562e07f9d22effe3fd493893602e8a8d24b961490f2c30",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.13"
+      "version": "1.0.14"
     },
     "rxdart": {
       "dependency": "transitive",
@@ -1603,31 +1770,11 @@
       "dependency": "transitive",
       "description": {
         "name": "safe_local_storage",
-        "sha256": "e9a21b6fec7a8aa62cc2585ff4c1b127df42f3185adbd2aca66b47abe2e80236",
+        "sha256": "287ea1f667c0b93cdc127dccc707158e2d81ee59fba0459c31a0c7da4d09c755",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
-    },
-    "screen_brightness_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_brightness_android",
-        "sha256": "d34f5321abd03bc3474f4c381f53d189117eba0b039eac1916aa92cca5fd0a96",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.3"
-    },
-    "screen_brightness_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "screen_brightness_platform_interface",
-        "sha256": "737bd47b57746bc4291cab1b8a5843ee881af499514881b0247ec77447ee769c",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.1.0"
+      "version": "2.0.3"
     },
     "screen_retriever": {
       "dependency": "transitive",
@@ -1693,31 +1840,31 @@
       "dependency": "direct main",
       "description": {
         "name": "shared_preferences",
-        "sha256": "6e8bf70b7fef813df4e9a36f658ac46d107db4b4cfe1048b477d4e453a8159f5",
+        "sha256": "2939ae520c9024cb197fc20dee269cd8cdbf564c8b5746374ec6cacdc5169e64",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.3"
+      "version": "2.5.4"
     },
     "shared_preferences_android": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "34266009473bf71d748912da4bf62d439185226c03e01e2d9687bc65bbfcb713",
+        "sha256": "8374d6200ab33ac99031a852eba4c8eb2170c4bf20778b3e2c9eccb45384fb41",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.15"
+      "version": "2.4.21"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "6a52cfcdaeac77cad8c97b539ff688ccfc458c007b4db12be584fbe5c0e49e03",
+        "sha256": "4e7eaffc2b17ba398759f1151415869a34771ba11ebbccd1b0145472a619a64f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.4"
+      "version": "2.5.6"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -1795,45 +1942,25 @@
       "source": "sdk",
       "version": "0.0.0"
     },
-    "smtc_windows": {
-      "dependency": "direct main",
-      "description": {
-        "name": "smtc_windows",
-        "sha256": "dee279b0ddf663c4c729a88bca4e57fb4861aa1b3d01e230bdbf1277b8bfe664",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.1.0"
-    },
     "source_gen": {
       "dependency": "transitive",
       "description": {
         "name": "source_gen",
-        "sha256": "9098ab86015c4f1d8af6486b547b11100e73b193e1899015033cb3e14ad20243",
+        "sha256": "1d562a3c1f713904ebbed50d2760217fd8a51ca170ac4b05b0db490699dbac17",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.2"
+      "version": "4.2.0"
     },
     "source_span": {
       "dependency": "transitive",
       "description": {
         "name": "source_span",
-        "sha256": "254ee5351d6cb365c859e20ee823c3bb479bf4a293c22d17a9f1bf144ce86f7c",
+        "sha256": "56a02f1f4cd1a2d96303c0144c93bd6d909eea6bee6bf5a0e0b685edbd4c47ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.10.1"
-    },
-    "sprintf": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sprintf",
-        "sha256": "1fc9ffe69d4df602376b52949af107d8f5703b77cda567c4d7d86a0693120f23",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "7.0.0"
+      "version": "1.10.2"
     },
     "sqflite": {
       "dependency": "transitive",
@@ -1979,21 +2106,21 @@
       "dependency": "direct main",
       "description": {
         "name": "system_theme",
-        "sha256": "5f93485401689601d4636a695f99f7c70a30873ee68c1d95025d908a3386be7e",
+        "sha256": "827cc5f94a6c3097a4c08d4f9eb11d345322f9deea5be1cb73611ff24bdf45bb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.2"
+      "version": "3.2.0"
     },
     "system_theme_web": {
       "dependency": "transitive",
       "description": {
         "name": "system_theme_web",
-        "sha256": "900c92c5c050ce58048f241ef9a17e5cd8629808325a05b473dc62a6e99bae77",
+        "sha256": "a354b25ff0788ed802b48b632187d344a841b2034f16e4f6cdaa295e4a41a8aa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.0.3"
+      "version": "0.0.4"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -2009,11 +2136,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "522f00f556e73044315fa4585ec3270f1808a4b186c936e612cab0b565ff1e00",
+        "sha256": "ab2726c1a94d3176a45960b6234466ec367179b87dd74f1611adb1f3b5fb9d55",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.6"
+      "version": "0.7.7"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -2025,6 +2152,16 @@
       "source": "hosted",
       "version": "1.4.0"
     },
+    "universal_io": {
+      "dependency": "transitive",
+      "description": {
+        "name": "universal_io",
+        "sha256": "f63cbc48103236abf48e345e07a03ce5757ea86285ed313a6a032596ed9301e2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.3.1"
+    },
     "universal_platform": {
       "dependency": "transitive",
       "description": {
@@ -2039,11 +2176,11 @@
       "dependency": "transitive",
       "description": {
         "name": "uri_parser",
-        "sha256": "ff4d2c720aca3f4f7d5445e23b11b2d15ef8af5ddce5164643f38ff962dcb270",
+        "sha256": "051c62e5f693de98ca9f130ee707f8916e2266945565926be3ff20659f7853ce",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.0"
+      "version": "3.0.2"
     },
     "url_launcher": {
       "dependency": "direct main",
@@ -2059,41 +2196,41 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "5c8b6c2d89a78f5a1cca70a73d9d5f86c701b36b42f9c9dac7bad592113c28e9",
+        "sha256": "767344bf3063897b5cf0db830e94f904528e6dd50a6dfaf839f0abf509009611",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.24"
+      "version": "6.3.28"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_ios",
-        "sha256": "d80b3f567a617cb923546034cc94bfe44eb15f989fe670b37f26abdb9d939cb7",
+        "sha256": "580fe5dfb51671ae38191d316e027f6b76272b026370708c2d898799750a02b0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.4"
+      "version": "6.4.1"
     },
     "url_launcher_linux": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_linux",
-        "sha256": "4e9ba368772369e3e08f231d2301b4ef72b9ff87c31192ef471b380ef29a4935",
+        "sha256": "d5e14138b3bc193a0f63c10a53c94b91d399df0512b1f29b94a043db7482384a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.1"
+      "version": "3.2.2"
     },
     "url_launcher_macos": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_macos",
-        "sha256": "c043a77d6600ac9c38300567f33ef12b0ef4f4783a2c1f00231d2b1941fea13f",
+        "sha256": "368adf46f71ad3c21b8f06614adb38346f193f3a59ba8fe9a2fd74133070ba18",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.3"
+      "version": "3.2.5"
     },
     "url_launcher_platform_interface": {
       "dependency": "transitive",
@@ -2109,31 +2246,31 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_web",
-        "sha256": "4bd2b7b4dc4d4d0b94e5babfffbca8eac1a126c7f3d6ecbc1a11013faa3abba2",
+        "sha256": "d0412fcf4c6b31ecfdb7762359b7206ffba3bbffd396c6d9f9c4616ece476c1f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.1"
+      "version": "2.4.2"
     },
     "url_launcher_windows": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_windows",
-        "sha256": "3284b6d2ac454cf34f114e1d3319866fdd1e19cdc329999057e44ffe936cfa77",
+        "sha256": "712c70ab1b99744ff066053cbe3e80c73332b38d46e5e945c98689b2e66fc15f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.4"
+      "version": "3.1.5"
     },
     "uuid": {
       "dependency": "transitive",
       "description": {
         "name": "uuid",
-        "sha256": "a5be9ef6618a7ac1e964353ef476418026db906c4facdedaa299b7a2e71690ff",
+        "sha256": "1fef9e8e11e2991bb773070d4656b7bd5d850967a2456cfc83cf47925ba79489",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.1"
+      "version": "4.5.3"
     },
     "vector_math": {
       "dependency": "transitive",
@@ -2155,25 +2292,25 @@
       "source": "hosted",
       "version": "15.0.2"
     },
-    "volume_controller": {
+    "wakelock_plus": {
       "dependency": "transitive",
       "description": {
-        "name": "volume_controller",
-        "sha256": "d75039e69c0d90e7810bfd47e3eedf29ff8543ea7a10392792e81f9bded7edf5",
+        "name": "wakelock_plus",
+        "sha256": "61713aa82b7f85c21c9f4cd0a148abd75f38a74ec645fcb1e446f882c82fd09b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.0"
+      "version": "1.3.3"
     },
-    "wakelock_plus": {
+    "wakelock_plus_ohos": {
       "dependency": "transitive",
       "description": {
-        "name": "wakelock_plus",
-        "sha256": "9296d40c9adbedaba95d1e704f4e0b434be446e2792948d0e4aa977048104228",
+        "name": "wakelock_plus_ohos",
+        "sha256": "b22af297411555b5ec0fe43ec2960cd5f019dd23b83853214ebe6dcc97b337bd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "0.0.3"
     },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
@@ -2186,24 +2323,24 @@
       "version": "1.3.0"
     },
     "watch_it": {
-      "dependency": "direct main",
+      "dependency": "transitive",
       "description": {
         "name": "watch_it",
-        "sha256": "0cc7b8eb1d4a6551ae2525fd310422f8f6c4b2a91313eaa38fc2e9297253eca5",
+        "sha256": "0449f08187ba70833dbca64fd9d7f098a53d4bd27ab5e9f49ae44b4c3a7577fa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.7.0"
+      "version": "2.4.2"
     },
     "watcher": {
       "dependency": "direct main",
       "description": {
         "name": "watcher",
-        "sha256": "592ab6e2892f67760543fb712ff0177f4ec76c031f02f5b4ff8d3fc5eb9fb61a",
+        "sha256": "1398c9f081a753f9226febe8900fce8f7d0a67163334e1c94a2438339d79d635",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.4"
+      "version": "1.2.1"
     },
     "waveform_visualizer": {
       "dependency": "direct main",
@@ -2295,6 +2432,16 @@
       "source": "hosted",
       "version": "6.6.1"
     },
+    "xxh3": {
+      "dependency": "transitive",
+      "description": {
+        "name": "xxh3",
+        "sha256": "399a0438f5d426785723c99da6b16e136f4953fb1e9db0bf270bd41dd4619916",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.2.0"
+    },
     "yaml": {
       "dependency": "transitive",
       "description": {
@@ -2309,11 +2456,11 @@
       "dependency": "direct main",
       "description": {
         "name": "yaru",
-        "sha256": "67ac8c3dc52a5d69c049056d5fa40b909973e10b36df3cffeb666de867532d79",
+        "sha256": "859f062535a51585689f7d72904e9533f7b1df93c0fe2e860591cff8f9371162",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.3.0"
+      "version": "9.0.1"
     },
     "yaru_window": {
       "dependency": "direct main",
@@ -2367,7 +2514,7 @@
     }
   },
   "sdks": {
-    "dart": ">=3.9.0 <4.0.0",
-    "flutter": ">=3.35.0"
+    "dart": ">=3.10.3 <4.0.0",
+    "flutter": ">=3.38.4"
   }
 }
