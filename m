From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.2.6 -> 2.3.9
Date: Thu, 24 Sep 2026 08:33:50 +0000
Message-ID: <566421.patch.2fa2aab4af48@nixpkgs.nixlore.dev>
In-Reply-To: <566421@nixpkgs.nixlore.dev>
References: <566421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566421/commits/2fa2aab4af489a5b423586290d308e4939076cf9
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/ech-http-deps.json |  12 ++
 pkgs/by-name/ka/kazumi/git-hashes.json    |  13 +-
 pkgs/by-name/ka/kazumi/package.nix        | 159 ++++++++++++--------
 pkgs/by-name/ka/kazumi/pubspec.lock.json  | 175 ++++++++--------------
 4 files changed, 173 insertions(+), 186 deletions(-)
 create mode 100644 pkgs/by-name/ka/kazumi/ech-http-deps.json

diff --git a/pkgs/by-name/ka/kazumi/ech-http-deps.json b/pkgs/by-name/ka/kazumi/ech-http-deps.json
new file mode 100644
index 000000000000..e36dcf815a49
--- /dev/null
+++ b/pkgs/by-name/ka/kazumi/ech-http-deps.json
@@ -0,0 +1,12 @@
+{
+  "aarch64-linux": {
+    "target": "linux-arm64",
+    "url": "https://github.com/ech-research/libechhttp-linux-build/releases/download/v0.1.1/libechhttp-deps-v0.1.1-linux-arm64.zip",
+    "hash": "sha256-Ah/2sLbJCdMuiN2ngnGcgVzPHE8cfwMQp6ReKleicbw="
+  },
+  "x86_64-linux": {
+    "target": "linux-x64",
+    "url": "https://github.com/ech-research/libechhttp-linux-build/releases/download/v0.1.1/libechhttp-deps-v0.1.1-linux-x64.zip",
+    "hash": "sha256-0SQqQ/SJn810rL7+jH2V4entjkwgNcV5jnR8wnLRpdY="
+  }
+}
diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 500fc50fd9cc..85ca5eabd7e2 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,14 +2,7 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_libs_android_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_libs_ios_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_libs_linux": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_libs_macos_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_libs_ohos": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_libs_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_libs_windows_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "media_kit_video": "sha256-nM6WJalSotWWvpEvDxaNXynEIMNh2yj5MSn7lLLcJsA=",
-  "webview_windows": "sha256-afBTwbam9YA0xvIYMtiJe+CKi8GWit1HqDR3J72r2o0="
+  "media_kit": "sha256-MJ7fccGYDLaH0H1FQ0A/hCYBHTe6Kkn/BFKe07bASgY=",
+  "media_kit_video": "sha256-MJ7fccGYDLaH0H1FQ0A/hCYBHTe6Kkn/BFKe07bASgY=",
+  "webview_windows": "sha256-BCj9yXUN/qkfmIK4o1VX+vErT3ckfUcxxR0AtTq9lwI="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index b5efafdf28f5..5ab62ae73c79 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   flutter,
+  fetchurl,
   fetchFromGitHub,
   autoPatchelfHook,
   alsa-lib,
@@ -9,83 +10,53 @@
   glib-networking,
   gst_all_1,
   libayatana-appindicator,
-  mimalloc,
   mpv-unwrapped,
   webkitgtk_4_1,
   _experimental-update-script-combinators,
   nix-update-script,
   runCommand,
+  writeShellApplication,
   yq-go,
   dart,
+  jq,
+  curl,
+  coreutils,
+  gnutar,
 }:
 
 let
-  version = "2.2.6";
+  version = "2.3.9";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-a2N9ucF+KNHmQ7hnL9GPOLYM4S9DEFlQ0I9mzLM5eEU=";
+    hash = "sha256-OHfWH+lkgriMH8d3xQxhFI+moPfNrYa/udoRZ8FKlqM=";
+  };
+
+  echDeps = lib.importJSON ./ech-http-deps.json;
+
+  echDep =
+    echDeps.${stdenv.hostPlatform.system}
+      or (throw "kazumi: unsupported platform ${stdenv.hostPlatform.system}");
+  echTarget = echDep.target;
+
+  echDepsSdk = fetchurl {
+    inherit (echDep) url hash;
   };
 in
+
 flutter.buildFlutterApplication {
   pname = "kazumi";
   inherit version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
-
   gitHashes = lib.importJSON ./git-hashes.json;
 
-  customSourceBuilders = {
-    # unofficial media_kit_libs_linux
-    media_kit_libs_linux =
-      { version, src, ... }:
-      stdenv.mkDerivation rec {
-        pname = "media_kit_libs_linux";
-        inherit version src;
-        inherit (src) passthru;
-
-        postPatch = ''
-          sed -i '/set(MIMALLOC "mimalloc-/,/add_custom_target/d' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-          sed -i '/set(PLUGIN_NAME "media_kit_libs_linux_plugin")/i add_custom_target("MIMALLOC_TARGET" ALL DEPENDS ${mimalloc}/lib/mimalloc.o)' libs/linux/media_kit_libs_linux/linux/CMakeLists.txt
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          cp -r . "$out"
-
-          runHook postInstall
-        '';
-      };
-    # unofficial media_kit_video
-    media_kit_video =
-      { version, src, ... }:
-      stdenv.mkDerivation rec {
-        pname = "media_kit_video";
-        inherit version src;
-        inherit (src) passthru;
-
-        postPatch = ''
-          sed -i '/if(ARCH_NAME STREQUAL "x86_64")/,/if(MEDIA_KIT_LIBS_AVAILABLE)/{ /if(MEDIA_KIT_LIBS_AVAILABLE)/!d; /set(LIBMPV_ZIP_URL/d }' media_kit_video/linux/CMakeLists.txt
-          sed -i '/if(MEDIA_KIT_LIBS_AVAILABLE)/i \
-            set(LIBMPV_UNZIP_DIR "${mpv-unwrapped}/lib")\n\
-            set(LIBMPV_PATH "${mpv-unwrapped}/lib")\n\
-            set(LIBMPV_HEADER_UNZIP_DIR "${mpv-unwrapped.dev}/include/mpv")' media_kit_video/linux/CMakeLists.txt
-        '';
-
-        installPhase = ''
-          runHook preInstall
-
-          cp -r . "$out"
-
-          runHook postInstall
-        '';
-      };
-  };
-
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    yq-go
+  ];
 
   buildInputs = [
     alsa-lib
@@ -102,29 +73,37 @@ flutter.buildFlutterApplication {
   ];
 
   postPatch = ''
-    # Fix compatibility issues with Flutter 3.24+ breaking API changes
-    substituteInPlace lib/pages/plugin_editor/plugin_view_page.dart \
-      --replace-fail "onReorderItem:" "onReorder:"
-
-    substituteInPlace lib/bean/dialog/material_bottom_sheet.dart \
-      --replace-fail 'TabBarScrollController' 'ScrollController' \
-      --replace-fail 'scrollController: _scrollController,' ""
-
-    # Disable Bangumi proxy by default
+    # Disable the Bangumi proxy by default.
     substituteInPlace lib/services/storage/settings_keys.dart \
       --replace-fail $'_SettingBoxKey.enableBangumiProxy,\n    true,' $'_SettingBoxKey.enableBangumiProxy,\n    false,'
   '';
 
+  preBuild = ''
+    # Configure media_kit to link system libraries, and configure ech_http to use the local cache.
+    yq --inplace \
+      '.hooks.user_defines = {
+        "media_kit": { "source": "system" },
+        "ech_http": { "binary_cache": ".dart_tool/ech_http_cache" }
+      }' \
+      pubspec.yaml
+
+    # Retrieve the cache filename hash from ech_http's package metadata to stay in sync with upstream.
+    echRoot="$(jq --raw-output '.packages[] | select(.name == "ech_http") | .rootUri | sub("file://"; "")' .dart_tool/package_config.json)"
+    echDigest="$(jq --raw-output '.targets["${echTarget}"].sha256' "$echRoot/lib/src/build_support/dependencies.json")"
+    mkdir -p .dart_tool/ech_http_cache
+    cp "${echDepsSdk}" ".dart_tool/ech_http_cache/${echTarget}-''${echDigest}.zip"
+  '';
+
   postInstall = ''
-    ln -snf ${mpv-unwrapped}/lib/libmpv.so.2 $out/app/$pname/lib/libmpv.so.2
     install -Dm 0644 assets/linux/io.github.Predidit.Kazumi.desktop -t $out/share/applications/
     install -Dm 0644 assets/images/logo/logo_linux.png $out/share/icons/hicolor/512x512/apps/io.github.Predidit.Kazumi.png
   '';
 
-  # Ensure HTTPS certificate bundle is available to fix TLS verification
   preFixup = ''
     gappsWrapperArgs+=(
+      # Ensure HTTPS certificate bundle is available to fix TLS verification
       --set SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"
+      --prefix LD_LIBRARY_PATH : "${mpv-unwrapped}/lib:$out/app/$pname/lib"
     )
   '';
 
@@ -138,6 +117,7 @@ flutter.buildFlutterApplication {
         ''
           yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
         '';
+
     updateScript = _experimental-update-script-combinators.sequence [
       (nix-update-script { })
       (
@@ -156,6 +136,55 @@ flutter.buildFlutterApplication {
         ];
         supportedFeatures = [ ];
       }
+      {
+        command = [
+          (lib.getExe (writeShellApplication {
+            name = "kazumi-update-ech-http-deps";
+            runtimeInputs = [
+              curl
+              jq
+              coreutils
+              gnutar
+            ];
+            text = ''
+              version="$(jq --raw-output '.packages.ech_http.version' ${lib.escapeShellArg (toString ./pubspec.lock.json)})"
+
+              tmp="$(mktemp -d)"
+              trap 'rm -rf "$tmp"' EXIT
+
+              curl --fail --silent --show-error --location \
+                "https://pub.dev/api/archives/ech_http-$version.tar.gz" |
+                tar --extract --gzip --directory "$tmp"
+
+              manifest="$tmp/lib/src/build_support/dependencies.json"
+
+              manifestUrl() {
+                jq --raw-output --arg target "$1" '.targets[$target].url' "$manifest"
+              }
+
+              manifestSha() {
+                jq --raw-output --arg target "$1" '.targets[$target].sha256' "$manifest"
+              }
+
+              toSri() {
+                printf '%s' "$1" | basenc --base16 --decode | base64 --wrap=0
+              }
+
+              jq --null-input \
+                --arg arm64Url "$(manifestUrl linux-arm64)" \
+                --arg arm64Hash "sha256-$(toSri "$(manifestSha linux-arm64)")" \
+                --arg x64Url "$(manifestUrl linux-x64)" \
+                --arg x64Hash "sha256-$(toSri "$(manifestSha linux-x64)")" \
+                '{
+                  "aarch64-linux": { target: "linux-arm64", url: $arm64Url, hash: $arm64Hash },
+                  "x86_64-linux": { target: "linux-x64", url: $x64Url, hash: $x64Hash },
+                }' \
+                > ${lib.escapeShellArg (toString ./ech-http-deps.json)}
+            '';
+          }))
+        ];
+        supportedFeatures = [ ];
+      }
     ];
   };
 
@@ -165,6 +194,6 @@ flutter.buildFlutterApplication {
     mainProgram = "kazumi";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ lonerOrz ];
-    platforms = lib.platforms.linux;
+    platforms = lib.attrNames echDeps;
   };
 }
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 061ac7342793..3e4ca37aa4e4 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -256,11 +256,11 @@
       "dependency": "direct main",
       "description": {
         "name": "canvas_danmaku",
-        "sha256": "59018315feefe497dd6b5a5c8059a1c40a4849b985f273704acc2faf20cd0d98",
+        "sha256": "1ff071d027b1cf3320d4b58ff1aee6811de51ce39b5b5773c2e0d7693e02d401",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.1"
+      "version": "0.3.3"
     },
     "characters": {
       "dependency": "transitive",
@@ -306,11 +306,11 @@
       "dependency": "transitive",
       "description": {
         "name": "code_assets",
-        "sha256": "83ccdaa064c980b5596c35dd64a8d3ecc68620174ab9b90b6343b753aa721687",
+        "sha256": "828110d598123b5ea96c00c9f3c72105bf79f8ee36c20a39b26209ade421ec57",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "2.1.0"
     },
     "collection": {
       "dependency": "transitive",
@@ -447,11 +447,11 @@
       "dependency": "direct main",
       "description": {
         "name": "dio",
-        "sha256": "aff32c08f92787a557dd5c0145ac91536481831a01b4648136373cddb0e64f8c",
+        "sha256": "0df44ebba85e503958eb75d07eedd3c86275a58c1d3eda2f2ce8f0a2c3abbb3c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.9.2"
+      "version": "5.11.0"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
@@ -477,11 +477,21 @@
       "dependency": "direct main",
       "description": {
         "name": "dynamic_color",
-        "sha256": "43a5a6679649a7731ab860334a5812f2067c2d9ce6452cf069c5e0c25336c17c",
+        "sha256": "4aeb76de323e8eb660bab5557d826ad7ebbf1434a598f0c6aa8a11a9696a6757",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.8.1"
+      "version": "1.9.0"
+    },
+    "ech_http": {
+      "dependency": "direct main",
+      "description": {
+        "name": "ech_http",
+        "sha256": "0fb7ae7fcc44e4a015e2b19a98c04d72cf65079467d61c1142c22fdc21fc4d2d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.1"
     },
     "equatable": {
       "dependency": "transitive",
@@ -861,11 +871,11 @@
       "dependency": "transitive",
       "description": {
         "name": "hooks",
-        "sha256": "025f060e86d2d4c3c47b56e33caf7f93bf9283340f26d23424ebcfccf34f621e",
+        "sha256": "eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.3"
+      "version": "2.2.0"
     },
     "html": {
       "dependency": "direct main",
@@ -878,7 +888,7 @@
       "version": "0.15.6"
     },
     "http": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "http",
         "sha256": "87721a4a50b19c7f1d49001e51409bddc46303966ce89a65af4f4e6004896412",
@@ -1001,11 +1011,11 @@
       "dependency": "transitive",
       "description": {
         "name": "intl",
-        "sha256": "3df61194eb431efc39c4ceba583b95633a403f46c9fd341e550ce0bfa50e9aa5",
+        "sha256": "1ca20c894b1717686a2319b8548763d812bc0aabdac580420a44c5178c57a867",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.20.2"
+      "version": "0.20.3"
     },
     "io": {
       "dependency": "transitive",
@@ -1171,11 +1181,11 @@
       "dependency": "transitive",
       "description": {
         "name": "matcher",
-        "sha256": "dc0b7dc7651697ea4ff3e69ef44b0407ea32c487a39fff6a4004fa585e901861",
+        "sha256": "31bd099b47c10cd1aeb55146a2d46ce0277630ecef3f7dae54ad7873f36696cd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.19"
+      "version": "0.12.20"
     },
     "material_color_utilities": {
       "dependency": "direct main",
@@ -1187,6 +1197,16 @@
       "source": "hosted",
       "version": "0.13.0"
     },
+    "material_new_shapes": {
+      "dependency": "direct main",
+      "description": {
+        "name": "material_new_shapes",
+        "sha256": "e4bc375205e187e8fb232573387112dd8c0dd45b03af8aa2b3c79eb4b9e3e0dc",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
     "maybe_just_nothing": {
       "dependency": "transitive",
       "description": {
@@ -1201,96 +1221,19 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
+        "ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
+        "resolved-ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
       "version": "1.1.11"
     },
-    "media_kit_libs_android_video": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "libs/android/media_kit_libs_android_video",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
-        "url": "https://github.com/Predidit/media-kit.git"
-      },
-      "source": "git",
-      "version": "1.3.6"
-    },
-    "media_kit_libs_ios_video": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
-        "url": "https://github.com/Predidit/media-kit.git"
-      },
-      "source": "git",
-      "version": "1.1.4"
-    },
-    "media_kit_libs_linux": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "libs/linux/media_kit_libs_linux",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
-        "url": "https://github.com/Predidit/media-kit.git"
-      },
-      "source": "git",
-      "version": "1.1.3"
-    },
-    "media_kit_libs_macos_video": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
-        "url": "https://github.com/Predidit/media-kit.git"
-      },
-      "source": "git",
-      "version": "1.1.4"
-    },
-    "media_kit_libs_ohos": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "libs/ohos/media_kit_libs_ohos",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
-        "url": "https://github.com/Predidit/media-kit.git"
-      },
-      "source": "git",
-      "version": "1.0.0"
-    },
-    "media_kit_libs_video": {
-      "dependency": "direct main",
-      "description": {
-        "path": "libs/universal/media_kit_libs_video",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
-        "url": "https://github.com/Predidit/media-kit.git"
-      },
-      "source": "git",
-      "version": "1.0.5"
-    },
-    "media_kit_libs_windows_video": {
-      "dependency": "direct overridden",
-      "description": {
-        "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
-        "url": "https://github.com/Predidit/media-kit.git"
-      },
-      "source": "git",
-      "version": "1.0.10"
-    },
     "media_kit_video": {
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "e3d51713f085068da32fb502ee65885547042661",
-        "resolved-ref": "e3d51713f085068da32fb502ee65885547042661",
+        "ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
+        "resolved-ref": "6b188ae978808a63e5b58b7ce61f7725238c04c5",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1310,11 +1253,11 @@
       "dependency": "transitive",
       "description": {
         "name": "meta",
-        "sha256": "1741988757a65eb6b36abe716829688cf01910bbf91c34354ff7ec1c3de2b349",
+        "sha256": "307249ce4ff29d58a18e97f6345f539382eb9c9c29ecda628900f31de0443dd9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.18.0"
+      "version": "1.19.0"
     },
     "mime": {
       "dependency": "transitive",
@@ -1360,11 +1303,11 @@
       "dependency": "transitive",
       "description": {
         "name": "native_toolchain_c",
-        "sha256": "6ba77bb18063eebe9de401f5e6437e95e1438af0a87a3a39084fbd37c90df572",
+        "sha256": "90eaad8059ebc2004a63810a4696ea9acdb02473e47ed3b6b3bafb100ac77e31",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.17.6"
+      "version": "0.19.5"
     },
     "nested": {
       "dependency": "transitive",
@@ -1390,11 +1333,11 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "100a1c87616ab6ed41ec263b083c0ef3261ee6cd1dc3b0f35f8ddfa4f996fe52",
+        "sha256": "ad56fd53a78ff6b1472fa59ff2a4e8b8ccabafc586fc263a1dfad0b99b5553e3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.3.0"
+      "version": "9.6.0"
     },
     "octo_image": {
       "dependency": "transitive",
@@ -1596,6 +1539,16 @@
       "source": "hosted",
       "version": "6.5.0"
     },
+    "process": {
+      "dependency": "transitive",
+      "description": {
+        "name": "process",
+        "sha256": "4242ba3508d37e01808bdf71ad1d5bb93a8d671bf2e7450e6b1b353fb0808891",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "5.0.6"
+    },
     "provider": {
       "dependency": "transitive",
       "description": {
@@ -1640,11 +1593,11 @@
       "dependency": "transitive",
       "description": {
         "name": "record_use",
-        "sha256": "2551bd8eecfe95d14ae75f6021ad0248be5c27f138c2ec12fcb52b500b3ba1ed",
+        "sha256": "1cb8564af8d43b464294411db9217f5ec04891c6f22ee2c32d73ae05e88a6bd2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "1.1.1"
     },
     "rfc_6901": {
       "dependency": "transitive",
@@ -2046,11 +1999,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "949a932224383300f01be9221c39180316445ecb8e7547f70a41a35bf421fb9e",
+        "sha256": "2a122cbe059f8b610d3a5415f42e255b6c17b1f21eee1d960f31080237fb4f11",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.11"
+      "version": "0.7.12"
     },
     "tray_manager": {
       "dependency": "direct main",
@@ -2236,11 +2189,11 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_math",
-        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
+        "sha256": "f36f9f3be64c6198714492bb455c11056e33e2f85d9a0b676a48301e44fdcf47",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.4.2"
     },
     "version": {
       "dependency": "transitive",
@@ -2346,8 +2299,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "8e3578e6032c93f1723f58db930d480b7828d796",
-        "resolved-ref": "8e3578e6032c93f1723f58db930d480b7828d796",
+        "ref": "2b3306d2bfb9f22cbb328743b60e547cf50f0c3c",
+        "resolved-ref": "2b3306d2bfb9f22cbb328743b60e547cf50f0c3c",
         "url": "https://github.com/Predidit/flutter-webview-windows.git"
       },
       "source": "git",
@@ -2436,6 +2389,6 @@
   },
   "sdks": {
     "dart": ">=3.11.0 <4.0.0",
-    "flutter": ">=3.44.8"
+    "flutter": "3.47.7"
   }
 }
