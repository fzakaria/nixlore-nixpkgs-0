From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piliplus: 2.1.0 -> 2.1.6.2
Date: Fri, 28 Aug 2026 17:00:41 +0000
Message-ID: <557448.patch.f817e32dfee4@nixpkgs.nixlore.dev>
In-Reply-To: <557448@nixpkgs.nixlore.dev>
References: <557448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557448/commits/f817e32dfee4848b48c3186d8bc8e173fae88968
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/pi/piliplus/git-hashes.json      |  40 +-
 .../pi/piliplus/no-remove-before-patch.patch  |  17 +
 pkgs/by-name/pi/piliplus/package.nix          |  97 ++-
 pkgs/by-name/pi/piliplus/pubspec.lock.json    | 684 ++++++++++--------
 pkgs/by-name/pi/piliplus/src-info.json        |   8 +-
 5 files changed, 505 insertions(+), 341 deletions(-)
 create mode 100644 pkgs/by-name/pi/piliplus/no-remove-before-patch.patch

diff --git a/pkgs/by-name/pi/piliplus/git-hashes.json b/pkgs/by-name/pi/piliplus/git-hashes.json
index 0af9e642b81f..0ae5df2141be 100644
--- a/pkgs/by-name/pi/piliplus/git-hashes.json
+++ b/pkgs/by-name/pi/piliplus/git-hashes.json
@@ -1,29 +1,29 @@
 {
-  "audio_service": "sha256-2b/FROzfYQhZpsyps54llX+X4jM9En0E+pTx/3r71fw=",
-  "cached_network_image_ce": "sha256-GvPukCxtFXnBt+jYVa15phJN/eNPT/xxV/SqmZ/0i28=",
-  "cached_network_image_platform_interface_ce": "sha256-GvPukCxtFXnBt+jYVa15phJN/eNPT/xxV/SqmZ/0i28=",
-  "canvas_danmaku": "sha256-JGbWwe/uR+QMvSVlEZ3k1W7FFkiFJK3sV3+1Lyubmcw=",
-  "catcher_2": "sha256-feYZPwU9T8aWrFi+s4/JX8Ng3xsuAXdyX3YaSw02zcw=",
-  "chat_bottom_container": "sha256-lasMrrYCBt/PJ+RluihKD5AKkpL3/2njoIetggpx3+w=",
-  "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "extended_nested_scroll_view": "sha256-D/yU7a0UWEzyXxmnoxGRAeKF6qR6qMcgKSdlD6PM2CY=",
-  "file_picker": "sha256-Ooqg0oUefgbfZ3W8Fqdr5dFa30/gXo8BfczZCof14vA=",
+  "audio_service": "sha256-BIcWJweiioTVjUjskj8VwoEhO9oWNYRvpScZTvFU/9k=",
+  "audio_session": "sha256-9k8a7j8TJmxSl44KfXuUTBFgX71jXV4E9HdV+wTyJLg=",
+  "cached_network_image_ce": "sha256-+zZONmYor8LcoKrZSuVen/z4a5O82i4JSdpb1yZIMsc=",
+  "cached_network_image_platform_interface_ce": "sha256-+zZONmYor8LcoKrZSuVen/z4a5O82i4JSdpb1yZIMsc=",
+  "canvas_danmaku": "sha256-IVIhIzK49yFqIT6MDo4KIzI3fEs8GfwvtiLcHd109ko=",
+  "catcher_2": "sha256-CQ2l8iB+/YCrMtEZhCgsUmCl/C1buAj696PQ7KdIGQo=",
+  "chat_bottom_container": "sha256-SUcPEb9eNCsllJ1O+wHXaUt2TuHbIGvxOMTk6GJgcSE=",
+  "extended_nested_scroll_view": "sha256-HZ4NJbkSBhvNet4i8ZtOI1ThBgWx+I17Dd/UbSERZkk=",
+  "flutter_html": "sha256-+AsTeOCEVWSCHm9o+3igt1xVFNaDFycJsqbF6c59RWY=",
   "flutter_inappwebview_android": "sha256-9BD8Lv89jK5JgFuqGo6NmQmCYDZPmDJWMN4rLjr2j2w=",
   "flutter_inappwebview_windows": "sha256-9BD8Lv89jK5JgFuqGo6NmQmCYDZPmDJWMN4rLjr2j2w=",
-  "flutter_smart_dialog": "sha256-Vq2SQ7TpM/TWaz5MrNUrc+4ANKQr0coA6hXbATTeKHc=",
-  "flutter_sortable_wrap": "sha256-Qj9Lzh+pJy+vHznGt5M3xwoJtaVtt00fxm4JJXL4bFI=",
+  "flutter_smart_dialog": "sha256-9B6YeziiIC1bJlr+1ydz7tyYJFbfYYuDTKw85B+CK9o=",
+  "flutter_sortable_wrap": "sha256-bDlCD33ZMDj2OmgvXE/eq3NYGDsiJMg23+YYkPQvBYA=",
   "font_awesome_flutter": "sha256-EcrAmglNHxm16gWTi4nYbTfKx0CCprllIyvlvYlz8wY=",
-  "get": "sha256-zQ2m29nKCEjGvresMaDBo1oYfQ6WrFVbMSitcGmxyhU=",
-  "jnigen": "sha256-MvNNW9q7aNjrhy8vrwhfSGXaiTVwBZ0I3MpsHDUYrQc=",
+  "get": "sha256-FUrFaVizlm8atBMRWCtWiKchyZ60hpLK1jEJzo7I2Cs=",
   "material_design_icons_flutter": "sha256-t2ENlgb3ZRIc6jvufVwKGcty+3Te6/+XP10YDBrosYM=",
-  "media_kit": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
-  "media_kit_libs_android_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
-  "media_kit_libs_ios_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
-  "media_kit_libs_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
-  "media_kit_libs_windows_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
-  "media_kit_native_event_loop": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
-  "media_kit_video": "sha256-HxBQJzpyAkaTag4d9ZtnDjgIFrF3bmOvKXTYrXV0Fvo=",
+  "media_kit": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
+  "media_kit_libs_android_video": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
+  "media_kit_libs_ios_video": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
+  "media_kit_libs_video": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
+  "media_kit_libs_windows_video": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
+  "media_kit_native_event_loop": "sha256-0qS6x6uhyQjX8Q9DjIVmpfX/C0zx+SMSRxrJTj0VXX8=",
+  "media_kit_video": "sha256-4f4QBSi/01xKm/R0hHxV7XjwBnINqjUw0e8vsvQJf/o=",
   "native_device_orientation": "sha256-yVO1rf3kPn1WDwRgwGwVqrxJREHN41vN7FC4lJPyaIc=",
+  "octo_image": "sha256-wWH3nH6uy75eD+jEiyKXjpI/JYkLbZcDqZfdLD6z2rA=",
   "super_sliver_list": "sha256-G24uRql1aIc1TDJwKqwQ72Pi4YbJybMn6lxOUySSDwk=",
   "webdav_client": "sha256-euNF7HdDtZ68BqSEq9BvO10BK09MxX2wWGoElFS0yeE=",
   "window_manager": "sha256-goeZVa2GzOaoC2cr5tElrUp/4+oDM/czV8bIKc0o/iY="
diff --git a/pkgs/by-name/pi/piliplus/no-remove-before-patch.patch b/pkgs/by-name/pi/piliplus/no-remove-before-patch.patch
new file mode 100644
index 000000000000..bcfd70526b3b
--- /dev/null
+++ b/pkgs/by-name/pi/piliplus/no-remove-before-patch.patch
@@ -0,0 +1,17 @@
+diff --git a/lib/scripts/patch.ps1 b/lib/scripts/patch.ps1
+index 1f4d05530..36aebae22 100644
+--- a/lib/scripts/patch.ps1
++++ b/lib/scripts/patch.ps1
+@@ -235,12 +235,10 @@ try {
+         Select-Object -Last 1
+ 
+     if ($MaterialUiDir) {
+-        Remove-Item -Path $MaterialUiDir.FullName -Recurse -Force
+     }
+ } catch {
+ }
+ 
+-flutter pub get
+ 
+ $MaterialUiDir = Get-ChildItem "$PubCacheDir/hosted/pub.dev" -Directory |
+     Where-Object { $_.Name -like "material_ui-*" } |
diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index a84e41d6bdf8..087938e3e846 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -1,22 +1,27 @@
 {
   lib,
   fetchFromGitHub,
-  flutter344,
+  flutter347,
   makeDesktopItem,
   copyDesktopItems,
+  buildPackages,
+  gitMinimal,
+  powershell,
   alsa-lib,
   mpv-unwrapped,
   libplacebo,
-  libappindicator,
   webkitgtk_4_1,
+  libxi,
+  libsysprof-capture,
 }:
 
 let
+  flutter = flutter347;
   srcInfo = lib.importJSON ./src-info.json;
   description = "Third-party Bilibili client developed in Flutter";
-  version = "2.1.0";
+  version = "2.1.6.2";
 in
-flutter344.buildFlutterApplication {
+flutter.buildFlutterApplication {
   pname = "piliplus";
   inherit version;
 
@@ -26,34 +31,96 @@ flutter344.buildFlutterApplication {
     inherit (srcInfo) rev hash;
   };
 
-  patches = [ ./disable-auto-update.patch ];
+  patches = [
+    ./disable-auto-update.patch
+
+    # lib/scripts/patch.ps1 normally deletes material_ui
+    # and runs `flutter pub get` to restore it.
+    # in nix we provide a writable pub cache ourselves
+    ./no-remove-before-patch.patch
+  ];
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   gitHashes = lib.importJSON ./git-hashes.json;
 
-  nativeBuildInputs = [ copyDesktopItems ];
+  nativeBuildInputs = [
+    gitMinimal # used extensively in lib/scripts/patch.ps1
+    powershell
+    copyDesktopItems
+  ];
 
   buildInputs = [
     alsa-lib
     mpv-unwrapped
     libplacebo
-    libappindicator
     webkitgtk_4_1
+    libxi
+    libsysprof-capture
   ];
 
-  # See lib/scripts/build.sh.
   preBuild = ''
-    cat <<EOL > lib/build_config.dart
-    class BuildConfig {
-      static const int versionCode = ${toString srcInfo.revCount};
-      static const String versionName = '${version}';
+    # Dart's native build hooks filter PKG_CONFIG_PATH out of the environment.
+    mkdir -p .pkg-config
+    makeWrapper ${lib.getExe buildPackages.pkg-config} "$PWD/.pkg-config/pkg-config" \
+      --prefix PKG_CONFIG_PATH : "$PKG_CONFIG_PATH"
+    export PATH="$PWD/.pkg-config:$PATH"
 
-      static const int buildTime = ${toString srcInfo.commitDate};
-      static const String commitHash = '${srcInfo.rev}';
+    # see lib/scripts/build.ps1
+    cat <<JSON > pili_release.json
+    {
+      "pili.hash": "${srcInfo.rev}",
+      "pili.name": "${version}",
+      "pili.code": ${toString srcInfo.revCount},
+      "pili.time": ${toString srcInfo.commitDate}
     }
-    EOL
+    JSON
+
+    export FLUTTER_ROOT="$PWD/.flutter-sdk"
+    cp -aL '${flutter.sdk}' "$FLUTTER_ROOT"
+    chmod -R u+w "$FLUTTER_ROOT"
+    git -C "$FLUTTER_ROOT" reset --hard HEAD
+
+    export PUB_CACHE="$PWD/.pub-cache"
+    mkdir -p "$PUB_CACHE/hosted/pub.dev"
+
+    # build a writable pub cache with the packages that patch.ps1 patches
+    buildWritablePubCache() {
+      packageDir="$(jq --arg packageName "$1" -r '
+        .packages[]
+        | select(.name == $packageName)
+        | .rootUri
+        | ltrimstr("file://")
+        | rtrimstr("/.")
+      ' .dart_tool/package_config.json)"
+      cacheDir="$PUB_CACHE/hosted/pub.dev/$(basename "$packageDir" | sed 's/^[^-]*-pub-//')"
+      cp -a "$packageDir" "$cacheDir"
+      chmod -R u+w "$cacheDir"
+      echo "$cacheDir"
+    }
+    materialUiCacheDir="$(buildWritablePubCache material_ui)"
+    buildWritablePubCache cupertino_ui > /dev/null
+
+    HOME="$PWD" GITHUB_WORKSPACE="$PWD" pwsh lib/scripts/patch.ps1 Linux
+
+    # point package resolution at the patched Flutter SDK and material_ui.
+    jq --arg flutterRoot "file://$FLUTTER_ROOT" --arg materialRoot "file://$materialUiCacheDir/." '
+      .packages |= map(
+        if (.rootUri | contains("flutter-sdk-")) then
+          if .name == "sky_engine" then .rootUri = "\($flutterRoot)/bin/cache/pkg/sky_engine/."
+          else .rootUri = "\($flutterRoot)/packages/\(.name)/."
+          end
+        elif .name == "material_ui" then .rootUri = $materialRoot
+        else .
+        end
+      )
+    ' .dart_tool/package_config.json > .dart_tool/package_config.json.tmp
+    mv .dart_tool/package_config.json.tmp .dart_tool/package_config.json
   '';
 
+  flutterBuildFlags = [ "--dart-define-from-file=pili_release.json" ];
+
+  extraWrapProgramArgs = "--prefix LD_LIBRARY_PATH : $out/app/piliplus/lib";
+
   postInstall = ''
     declare -A sizes=(
       [mdpi]=128
diff --git a/pkgs/by-name/pi/piliplus/pubspec.lock.json b/pkgs/by-name/pi/piliplus/pubspec.lock.json
index bd7dc5e4afa4..189e7b20e189 100644
--- a/pkgs/by-name/pi/piliplus/pubspec.lock.json
+++ b/pkgs/by-name/pi/piliplus/pubspec.lock.json
@@ -4,21 +4,31 @@
       "dependency": "transitive",
       "description": {
         "name": "_fe_analyzer_shared",
-        "sha256": "cd6add6f846f35fb79f3c315296703c1a24f3cfd7f4739d91a74961c1c7e9f1b",
+        "sha256": "48e48f73a431eb269eec66d243a63a07ed90ef9417a74047a3b98d52338626ad",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "100.0.0"
+      "version": "109.0.0"
     },
     "analyzer": {
       "dependency": "transitive",
       "description": {
         "name": "analyzer",
-        "sha256": "6ba98576948803398b69e3a444df24eacdbe12ed699c7014e120ea38552debbf",
+        "sha256": "6d377901d198536b648172974d9d4f277910502cad92193466869cac0ff34990",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.0.0"
+      "version": "14.5.0"
+    },
+    "android_file_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "android_file_picker",
+        "sha256": "537bce9a43bc6fc08670cb68498251acc6eb9134b86a391b43e1f7c863588388",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.1"
     },
     "ansicolor": {
       "dependency": "transitive",
@@ -34,21 +44,21 @@
       "dependency": "direct main",
       "description": {
         "name": "app_links",
-        "sha256": "f8db46d2ea9ff6f3a37191a7fd5b7813da1253ace8c32c1b9eadace41d1188ea",
+        "sha256": "08ba88bf19d9edea33130cb71c8ced2cb982b4e00b82efef4a434d1357bc69c3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.2.1"
+      "version": "7.2.2"
     },
     "app_links_linux": {
       "dependency": "transitive",
       "description": {
         "name": "app_links_linux",
-        "sha256": "f5f7173a78609f3dfd4c2ff2c95bd559ab43c80a87dc6a095921d96c05688c81",
+        "sha256": "9ccb5802085a1e57bb07b6256fd1d61a78c7ec104944d4965e62938b4fefd9cb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.3"
+      "version": "1.0.4"
     },
     "app_links_platform_interface": {
       "dependency": "transitive",
@@ -64,21 +74,21 @@
       "dependency": "transitive",
       "description": {
         "name": "app_links_web",
-        "sha256": "af060ed76183f9e2b87510a9480e56a5352b6c249778d07bd2c95fc35632a555",
+        "sha256": "382d32c6f486f15b1d7f5d6a37a70a481a4fc08382eef419d373169921a3e765",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.4"
+      "version": "1.0.5"
     },
     "archive": {
       "dependency": "direct main",
       "description": {
         "name": "archive",
-        "sha256": "a96e8b390886ee8abb49b7bd3ac8df6f451c621619f52a26e815fdcf568959ff",
+        "sha256": "3aa20c6b5617b632a1b7198dcca3d88065d37232485b9a6c6c14dc8f5357d279",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.9"
+      "version": "4.4.0"
     },
     "args": {
       "dependency": "transitive",
@@ -114,8 +124,8 @@
       "dependency": "direct main",
       "description": {
         "path": "audio_service",
-        "ref": "main",
-        "resolved-ref": "e0860cf42618880b7e4fc5843d1e297c93d23922",
+        "ref": "dev",
+        "resolved-ref": "9f91eb8d6aa0905661ab3914ebdd3c9fb5c37cc2",
         "url": "https://github.com/bggRGjQaUbCoE/audio_service.git"
       },
       "source": "git",
@@ -144,22 +154,23 @@
     "audio_session": {
       "dependency": "direct main",
       "description": {
-        "name": "audio_session",
-        "sha256": "f9e7711a0e24ca8b40f5d7ac374c3c6e55016f3157912badd18199cdbbca5c4d",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "dev",
+        "resolved-ref": "c8c2143c1720292801f72867e29ddeb50c36134e",
+        "url": "https://github.com/bggRGjQaUbCoE/audio_session.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "0.2.4"
     },
     "battery_plus": {
       "dependency": "direct main",
       "description": {
         "name": "battery_plus",
-        "sha256": "f14567a9548ac57c010df641acbd35869429b3dc234fec0bb61b01f429285e61",
+        "sha256": "49f75523cd5461a44202d67c5e1c73b790f16a822475b6f116d50714cd64a0ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.0"
+      "version": "7.1.2"
     },
     "battery_plus_platform_interface": {
       "dependency": "transitive",
@@ -195,69 +206,69 @@
       "dependency": "transitive",
       "description": {
         "name": "build",
-        "sha256": "45d14a0fb23e018d8287c32fc98d726ce466b231928ed9b9200f29bd3ccd39ae",
+        "sha256": "8a5c5761af8e31748bba3c82f68925ace40f3225c3eea25be9beb57eca7cd7a8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.7"
+      "version": "4.0.11"
     },
     "build_config": {
       "dependency": "transitive",
       "description": {
         "name": "build_config",
-        "sha256": "f2c223156a26eea323e6244b85141d76413a80aeee9fe0b380773789fabaf8ae",
+        "sha256": "d466ed2dc9c6cd1d169948879b84ee061eb5e22c64a7c6089879c6296d272a8d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.1"
+      "version": "1.3.3"
     },
     "build_daemon": {
       "dependency": "transitive",
       "description": {
         "name": "build_daemon",
-        "sha256": "fd754058c342243718d5171a95f352cfc9fcf0cba8cfa26df67cb13a5836db78",
+        "sha256": "e1d40ef3f7934986d5da2271b1ba07794921ce263e44d622fb6c406d76589e33",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.1.2"
+      "version": "4.1.6"
     },
     "build_runner": {
       "dependency": "direct dev",
       "description": {
         "name": "build_runner",
-        "sha256": "5367e521935b102bdf1e735d2aab461e36b2edca6517662d088dd04cc39f8d16",
+        "sha256": "6feadd32d90a68253c1f7b4fcff76adb4b41ad32a53f8bad835dc65f01ac9dc5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.15.1"
+      "version": "2.16.2"
     },
     "built_collection": {
       "dependency": "transitive",
       "description": {
         "name": "built_collection",
-        "sha256": "376e3dd27b51ea877c28d525560790aee2e6fbb5f20e2f85d5081027d94e2100",
+        "sha256": "44922ecebd8e3d0cef743dadd3b54df4e87e2a4c52a29465a1872aa9e192caa8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.1.1"
+      "version": "5.1.2"
     },
     "built_value": {
       "dependency": "transitive",
       "description": {
         "name": "built_value",
-        "sha256": "34e4067d30ce212937df995f03b69992eea683539ceeac7f679a1f1eba055b56",
+        "sha256": "f87ea98192116f7093cb214551ce1929caae0681fdba282b3d8b4462adee7bb7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "8.12.6"
+      "version": "8.13.0"
     },
     "cached_network_image_ce": {
       "dependency": "direct main",
       "description": {
         "path": "cached_network_image",
         "ref": "develop",
-        "resolved-ref": "6ad91e9bf71254803e222b7d254751576f2f6d7b",
-        "url": "https://github.com/My-Responsitories/flutter_cached_network_image_ce.git"
+        "resolved-ref": "733d4aae9cadaafa9e16f20a6f6a3682c935de01",
+        "url": "https://github.com/bggRGjQaUbCoE/flutter_cached_network_image_ce.git"
       },
       "source": "git",
       "version": "4.6.4"
@@ -266,9 +277,9 @@
       "dependency": "transitive",
       "description": {
         "path": "cached_network_image_platform_interface",
-        "ref": "6ad91e9bf71254803e222b7d254751576f2f6d7b",
-        "resolved-ref": "6ad91e9bf71254803e222b7d254751576f2f6d7b",
-        "url": "https://github.com/My-Responsitories/flutter_cached_network_image_ce.git"
+        "ref": "733d4aae9cadaafa9e16f20a6f6a3682c935de01",
+        "resolved-ref": "733d4aae9cadaafa9e16f20a6f6a3682c935de01",
+        "url": "https://github.com/bggRGjQaUbCoE/flutter_cached_network_image_ce.git"
       },
       "source": "git",
       "version": "5.2.0"
@@ -278,7 +289,7 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "697d4516df2fc3ba7417c7ce9aba079d34ba13e5",
+        "resolved-ref": "275046d8647a6a26cba1d0dadb9e28688cb3dbf1",
         "url": "https://github.com/bggRGjQaUbCoE/canvas_danmaku.git"
       },
       "source": "git",
@@ -289,7 +300,7 @@
       "description": {
         "path": ".",
         "ref": "dev",
-        "resolved-ref": "9138d8d2aeefc564efd2f35fde3f54ad1b7e89a7",
+        "resolved-ref": "0a9f6fd4ee2ac13ab75591ea70530e245ddb4366",
         "url": "https://github.com/My-Responsitories/catcher_2.git"
       },
       "source": "git",
@@ -310,11 +321,11 @@
       "description": {
         "path": "packages/chat_bottom_container",
         "ref": "dev",
-        "resolved-ref": "e5e74d45eef94c416b34a0727268b0de0ffa2ada",
+        "resolved-ref": "d2f7b8df63126d9f347c1320de10db15deab06db",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_chat_packages.git"
       },
       "source": "git",
-      "version": "0.5.1"
+      "version": "0.5.2"
     },
     "checked_yaml": {
       "dependency": "transitive",
@@ -350,21 +361,31 @@
       "dependency": "transitive",
       "description": {
         "name": "clock",
-        "sha256": "fddb70d9b5277016c77a80201021d40a2247104d9f4aa7bab7157b7e3f05b84b",
+        "sha256": "e51d50bca3217c9a9fa2b41a30e4a38971133f5f9ec7a3d57bae095007f1d28e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.1.2"
+      "version": "1.1.3"
+    },
+    "cnativeapi": {
+      "dependency": "transitive",
+      "description": {
+        "name": "cnativeapi",
+        "sha256": "251fb93cd7ec205445fa512ee5ddeb0b82b3273d071cfc0784ddffbbdebbf5d3",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.2"
     },
     "code_assets": {
       "dependency": "transitive",
       "description": {
         "name": "code_assets",
-        "sha256": "bf394f466ba9205f1812a0433b392d6af280f155f56651eda7c18cc32ed493b8",
+        "sha256": "828110d598123b5ea96c00c9f3c72105bf79f8ee36c20a39b26209ade421ec57",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.1"
+      "version": "2.1.0"
     },
     "collection": {
       "dependency": "direct main",
@@ -380,11 +401,11 @@
       "dependency": "direct main",
       "description": {
         "name": "connectivity_plus",
-        "sha256": "cad0e811a289ea2a941119dc483c204ec1684cbb9a8fc7351fe4a230b8313160",
+        "sha256": "762c99f890ca8bf87f7337236f99edd42793843bc6c3631da294a76653a54bd0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.2.0"
+      "version": "7.3.1"
     },
     "connectivity_plus_platform_interface": {
       "dependency": "transitive",
@@ -420,11 +441,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cross_file",
-        "sha256": "92c9c43c383bfa1c32079d3bc492d55d6d4318044b7b47edaff8971cbb555c51",
+        "sha256": "f141ea4f277af142a0356955707f6556f37b03947d39d55585981a06ca437bd6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.5+4"
+      "version": "0.3.5+5"
     },
     "crypto": {
       "dependency": "direct main",
@@ -446,46 +467,45 @@
       "source": "hosted",
       "version": "1.0.2"
     },
+    "cupertino_ui": {
+      "dependency": "direct main",
+      "description": {
+        "name": "cupertino_ui",
+        "sha256": "ea0b8170b40a86262b2fc21ac0625303f52df209dbf6fccc2b98b27eff44f6ce",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.2"
+    },
     "dart_style": {
       "dependency": "transitive",
       "description": {
         "name": "dart_style",
-        "sha256": "59d53ef8eaed9d288ed9767618e2b31c4fa0383a127db59d5eb2e737a7638a60",
+        "sha256": "82ade9fc4273f29ed673e33166944465225b4f7fc5d4aaef48605cc751c18fc1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.9"
+      "version": "3.1.13"
     },
     "dbus": {
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "0ce9b0a839e6dee59a37a623d2fc26a35bbbe6404213e419b0d6411023d62645",
+        "sha256": "a48d5da28e89bd02196e80d81ed8d7954923d00a0f4a68cc20b575038f023383",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.14"
-    },
-    "desktop_webview_window": {
-      "dependency": "direct main",
-      "description": {
-        "path": ".",
-        "ref": "main",
-        "resolved-ref": "b429f8ba6b8a99cd0f7eb5fe8d1621f325635c3d",
-        "url": "https://github.com/Predidit/linux_webview_window"
-      },
-      "source": "git",
-      "version": "0.2.4"
+      "version": "0.7.15"
     },
     "device_info_plus": {
       "dependency": "direct main",
       "description": {
         "name": "device_info_plus",
-        "sha256": "0891702f96b2e465fe567b7ec448380e6b1c14f60af552a8536d9f583b6b8442",
+        "sha256": "ade1c36f8355d6284c98e4a47992ea263887ed3d1acb281e37635dd45f04c4aa",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.2.0"
+      "version": "13.3.0"
     },
     "device_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -501,31 +521,31 @@
       "dependency": "direct main",
       "description": {
         "name": "dio",
-        "sha256": "ea2bad3c89a27635ce2d85cce4d6b199da49a5a48ec77b03e45b65a3b90922b0",
+        "sha256": "852ec3b48cc431ac04fff978413c541502b67ffc3e26921e74e3d994694192c1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.10.0"
+      "version": "5.11.1"
     },
     "dio_http2_adapter": {
       "dependency": "direct main",
       "description": {
         "name": "dio_http2_adapter",
-        "sha256": "c56522c50bb3bab7e3ca77c153b0f03ae672a87d8c32e46be8f2868693ec9f0a",
+        "sha256": "92c9dd3c3a80bf50f8ac3cde5751a02b63b9149eb9084dd5c0aede286ad10269",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.7.1"
+      "version": "2.9.0"
     },
     "dio_web_adapter": {
       "dependency": "transitive",
       "description": {
         "name": "dio_web_adapter",
-        "sha256": "dd58dc3861eb36edb13b217efc006a1c21e5bbc341de8c229b85634fa5e362e4",
+        "sha256": "3a1b2cd7be71086f38504956e3ebcd2837288d231ff454bafa78021244102bfc",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.2.2"
     },
     "dlna_dart": {
       "dependency": "direct main",
@@ -541,11 +561,11 @@
       "dependency": "direct main",
       "description": {
         "name": "dynamic_color",
-        "sha256": "43a5a6679649a7731ab860334a5812f2067c2d9ce6452cf069c5e0c25336c17c",
+        "sha256": "869b3bce0100eb519768ecd71c0111f0b5ea679f5f62e1f59c49d80067e730c5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.8.1"
+      "version": "2.1.0"
     },
     "easy_debounce": {
       "dependency": "direct main",
@@ -577,22 +597,12 @@
       "source": "hosted",
       "version": "2.1.0"
     },
-    "extended_list_library": {
-      "dependency": "transitive",
-      "description": {
-        "name": "extended_list_library",
-        "sha256": "cb424a04464e89bd6737f9ae025029bd8e913c7bf37101ad10c2defe0238d842",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.0.0"
-    },
     "extended_nested_scroll_view": {
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "mod",
-        "resolved-ref": "161cd202c20bf0ba2394e3a86381d58864dc9e4e",
+        "ref": "dev",
+        "resolved-ref": "d9136d5d85f41cd92f80771b84ef7c9d4c97e95c",
         "url": "https://github.com/bggRGjQaUbCoE/extended_nested_scroll_view.git"
       },
       "source": "git",
@@ -609,7 +619,7 @@
       "version": "1.3.3"
     },
     "ffi": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "ffi",
         "sha256": "6d7fd89431262d8f3125e81b50d3847a091d846eafcd4fdb88dd06f36d705a45",
@@ -641,33 +651,72 @@
     "file_picker": {
       "dependency": "direct main",
       "description": {
-        "path": ".",
-        "ref": "dev",
-        "resolved-ref": "02eb0aede6ca2278bea54eb5cc9ec520bf8165fc",
-        "url": "https://github.com/bggRGjQaUbCoE/flutter_file_picker.git"
+        "name": "file_picker",
+        "sha256": "98c0b156b6380ba55bc767a14e2e6b3feb246e713ad40092424596fa79005bea",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "12.0.0-beta.7"
+      "source": "hosted",
+      "version": "13.1.0"
+    },
+    "file_picker_darwin": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_darwin",
+        "sha256": "3df1dc8e881de9ffd3953c9e482ac5d6e1ffe1e7f7b231b5695543e251ab7918",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.3"
+    },
+    "file_picker_linux": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_linux",
+        "sha256": "e7db600f50672ce5ebbe422ac0906e0f3d2a476188cc93e7126afee12bf08063",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.0"
+    },
+    "file_picker_platform_interface": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_platform_interface",
+        "sha256": "bbdc085a6f168e63f147e9ce8988f79fa0800a58e7f25a48f762c60837107ba5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.0.0"
+    },
+    "file_picker_web": {
+      "dependency": "transitive",
+      "description": {
+        "name": "file_picker_web",
+        "sha256": "32af8262aca907b02b8970b32328b0312db0b42ba6f930be6d27fde179d59b7d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.0"
     },
     "file_selector_linux": {
       "dependency": "transitive",
       "description": {
         "name": "file_selector_linux",
-        "sha256": "2567f398e06ac72dcf2e98a0c95df2a9edd03c2c2e0cacd4780f20cdf56263a0",
+        "sha256": "da76400e7872ce7637ffdce12749ec24169c25f6195c28372208e65a24bcd2ab",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.4"
+      "version": "0.9.4+1"
     },
     "file_selector_macos": {
       "dependency": "transitive",
       "description": {
         "name": "file_selector_macos",
-        "sha256": "5e0bbe9c312416f1787a68259ea1505b52f258c587f12920422671807c4d618a",
+        "sha256": "d57c62362766b5e7ae739448650b66c6aab7a68ba7ecc65e04018652645ae0f4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.5"
+      "version": "0.9.5+1"
     },
     "file_selector_platform_interface": {
       "dependency": "transitive",
@@ -683,11 +732,11 @@
       "dependency": "transitive",
       "description": {
         "name": "file_selector_windows",
-        "sha256": "62197474ae75893a62df75939c777763d39c2bc5f73ce5b88497208bc269abfd",
+        "sha256": "fbefc5fb92c6d3cbe8d284a2cd971b593bb07d2cd6da8557b81a862250b4acec",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.9.3+5"
+      "version": "0.9.3+6"
     },
     "fixnum": {
       "dependency": "direct main",
@@ -713,11 +762,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flex_seed_scheme",
-        "sha256": "a3183753bbcfc3af106224bff3ab3e1844b73f58062136b7499919f49f3667e7",
+        "sha256": "08f9ee11f9a08c2dee76d0a07ea824c8a09ea4db9456e32ac4f6dfb34d28392c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.0.1"
+      "version": "5.0.1"
     },
     "flutter": {
       "dependency": "direct main",
@@ -738,11 +787,12 @@
     "flutter_html": {
       "dependency": "direct main",
       "description": {
-        "name": "flutter_html",
-        "sha256": "38a2fd702ffdf3243fb7441ab58aa1bc7e6922d95a50db76534de8260638558d",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "dev",
+        "resolved-ref": "e33a789a4dce561267a995d3bc48c638c3950e02",
+        "url": "https://github.com/bggRGjQaUbCoE/flutter_html.git"
       },
-      "source": "hosted",
+      "source": "git",
       "version": "3.0.0"
     },
     "flutter_inappwebview": {
@@ -878,23 +928,33 @@
       "description": {
         "path": ".",
         "ref": "main",
-        "resolved-ref": "1dbede0ee22f161ec2c928e1e82f0ae9339a097d",
+        "resolved-ref": "5a1be84314e8c53efa3b7324cd8dc535fefe931a",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_smart_dialog.git"
       },
       "source": "git",
-      "version": "5.1.0"
+      "version": "5.3.0"
     },
     "flutter_sortable_wrap": {
       "dependency": "direct main",
       "description": {
         "path": ".",
         "ref": "master",
-        "resolved-ref": "ed2d47c7a8cc0d218bc322ab770fd19c0b56a863",
+        "resolved-ref": "4c26cbdad3b6efb5625cc5bd5fd0ae2459bf31f7",
         "url": "https://github.com/bggRGjQaUbCoE/flutter_sortable_wrap.git"
       },
       "source": "git",
       "version": "1.0.6"
     },
+    "flutter_staggered_grid_view": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_staggered_grid_view",
+        "sha256": "19e7abb550c96fbfeb546b23f3ff356ee7c59a019a651f8f102a4ba9b7349395",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.7.0"
+    },
     "flutter_svg": {
       "dependency": "direct main",
       "description": {
@@ -915,11 +975,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_volume_controller",
-        "sha256": "78297fd48ce6330d39a11a4c1ae219a3256249f99dec34cfbe9323d2cbb5ebb9",
+        "sha256": "f9ba12aa17880c1ee3e1668f14eefbc6704e2fed90ed0b2ca97b7dee71133240",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.1"
+      "version": "2.0.2"
     },
     "flutter_web_plugins": {
       "dependency": "transitive",
@@ -942,8 +1002,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "version_4.7.2",
-        "resolved-ref": "388fcb22ef24ac0a693949148d29fa6b4922159f",
+        "ref": "dev",
+        "resolved-ref": "3e65da893d9736135b2631a39e46c8f5388c2536",
         "url": "https://github.com/bggRGjQaUbCoE/getx.git"
       },
       "source": "git",
@@ -953,11 +1013,11 @@
       "dependency": "transitive",
       "description": {
         "name": "glob",
-        "sha256": "c3f1ee72c96f8f78935e18aa8cecced9ab132419e8625dc187e1c2408efc20de",
+        "sha256": "218aeb56050c714f62a3182775320dfa04602b55074873e24e31bbd39bda96fb",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.3"
+      "version": "2.2.0"
     },
     "graphs": {
       "dependency": "transitive",
@@ -969,45 +1029,35 @@
       "source": "hosted",
       "version": "2.3.2"
     },
-    "gtk": {
-      "dependency": "transitive",
-      "description": {
-        "name": "gtk",
-        "sha256": "4ff85b2a16724029dd9e5bbb5a94b6918f9973f74ba571c949d2002801879cf5",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.2.0"
-    },
     "hive_ce": {
       "dependency": "direct main",
       "description": {
         "name": "hive_ce",
-        "sha256": "8e9980e68643afb1e765d3af32b47996552a64e190d03faf622cea07c1294418",
+        "sha256": "85d43209e2b4903a95d65d054407ea9ad4989d17b4d47e71732070d41b427c87",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.19.3"
+      "version": "2.20.2"
     },
     "hooks": {
       "dependency": "transitive",
       "description": {
         "name": "hooks",
-        "sha256": "9a62a50b50b769a737bc0a8ff381f333529df3ab746b2f6b02e83760231455ba",
+        "sha256": "eaac480a35ec0814146c2c48d96aaa829e0e44a7662c88ae84c9edf4bc35651f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.2"
+      "version": "2.2.0"
     },
     "html": {
       "dependency": "direct main",
       "description": {
         "name": "html",
-        "sha256": "6d1264f2dffa1b1101c25a91dff0dc2daee4c18e87cd8538729773c073dbf602",
+        "sha256": "43b67b8f43321ab066817dfac5619596c98bb1b61624e77203bb4351785f9699",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.15.6"
+      "version": "0.15.7"
     },
     "http": {
       "dependency": "transitive",
@@ -1053,11 +1103,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image",
-        "sha256": "f9881ff4998044947ec38d098bc7c8316ae1186fa786eddffdb867b9bc94dfce",
+        "sha256": "0be525eb917b032c7c9c980597c508a255814a858bd8d9abfc9c57e04f3ebf89",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.8.0"
+      "version": "4.10.2"
     },
     "image_cropper": {
       "dependency": "direct main",
@@ -1093,21 +1143,21 @@
       "dependency": "direct main",
       "description": {
         "name": "image_picker",
-        "sha256": "d8402284df184bc05f4a2210c6c23983b0720f4cd87cbd05c5390a78af602667",
+        "sha256": "e71b1bd9e40124041128d60fc3034c7b1598e1bba4e570bba0c70301c817013a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.3"
+      "version": "1.2.4"
     },
     "image_picker_android": {
       "dependency": "transitive",
       "description": {
         "name": "image_picker_android",
-        "sha256": "6f3a1995eafb000333174fae92202622033b0ee7fd917a6cd3730295264df84a",
+        "sha256": "8a7823d5d3e884f7780829d85d92110d072bdcd9ed48e2be158d2abe91a912d4",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.13+19"
+      "version": "0.8.13+25"
     },
     "image_picker_for_web": {
       "dependency": "transitive",
@@ -1123,11 +1173,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image_picker_ios",
-        "sha256": "b9c4a438a9ff4f60808c9cf0039b93a42bb6c2211ef6ebb647394b2b3fa84588",
+        "sha256": "4fb88d4350ffc208c2a09fc321db1f80282688716b8cfe10c8c80acc5ae8934a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.8.13+6"
+      "version": "0.8.13+10"
     },
     "image_picker_linux": {
       "dependency": "transitive",
@@ -1153,11 +1203,11 @@
       "dependency": "transitive",
       "description": {
         "name": "image_picker_platform_interface",
-        "sha256": "567e056716333a1647c64bb6bd873cff7622233a5c3f694be28a583d4715690c",
+        "sha256": "2dee4b4e3be429db71472c9c559c981498070a61af1ba82e0e4986fc5dadc042",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.11.1"
+      "version": "2.11.2"
     },
     "image_picker_windows": {
       "dependency": "transitive",
@@ -1173,21 +1223,21 @@
       "dependency": "direct main",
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
       "description": {
         "name": "io",
-        "sha256": "dfd5a80599cf0165756e3181807ed3e77daf6dd4137caaad72d0b7931597650b",
+        "sha256": "2635216ca6a737e60de577ffa1a48a0bec76ca8a62917cfc1bb88c14c570646f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.5"
+      "version": "1.1.0"
     },
     "isolate_channel": {
       "dependency": "transitive",
@@ -1203,32 +1253,41 @@
       "dependency": "direct main",
       "description": {
         "name": "jni",
-        "sha256": "c2230682d5bc2362c1c9e8d3c7f406d9cbba23ab3f2e203a025dd47e0fb2e68f",
+        "sha256": "6b9ca0602fef0230e83149afbe3f9f8227e94f2bbe84a1da4f14d699742f402d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.0"
+      "version": "1.1.0"
     },
     "jni_flutter": {
       "dependency": "transitive",
       "description": {
         "name": "jni_flutter",
-        "sha256": "8b59e590786050b1cd866677dddaf76b1ade5e7bc751abe04b86e84d379d3ba6",
+        "sha256": "0dd33d67797560f66e961a6053882d4df54bd345bf063b8fe7ea133f7ad8b191",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.1"
+      "version": "1.0.4+1"
+    },
+    "jni_util": {
+      "dependency": "transitive",
+      "description": {
+        "name": "jni_util",
+        "sha256": "1ba86da04a5f2bf18fde2edb235587e70c5b0fc5bd4ba955f46b00942c3fc35f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
     },
     "jnigen": {
       "dependency": "direct dev",
       "description": {
-        "path": "pkgs/jnigen",
-        "ref": "55520836d363aac7f1ebae47387d03a30302be7b",
-        "resolved-ref": "55520836d363aac7f1ebae47387d03a30302be7b",
-        "url": "https://github.com/dart-lang/native.git"
+        "name": "jnigen",
+        "sha256": "2055cf3b8a9e800af37f1ede3e9f86c02695f7bbb4f3bed3eab0457c14b75580",
+        "url": "https://pub.dev"
       },
-      "source": "git",
-      "version": "0.17.0-wip"
+      "source": "hosted",
+      "version": "1.0.1"
     },
     "js": {
       "dependency": "transitive",
@@ -1314,11 +1373,11 @@
       "dependency": "direct main",
       "description": {
         "name": "logger",
-        "sha256": "25aee487596a6257655a1e091ec2ae66bc30e7af663592cc3a27e6591e05035c",
+        "sha256": "2a0dc097e7b01d942475bdd552356db2d0f768b05540bd4b2b53f1840f2239a7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.7.0"
+      "version": "2.8.0"
     },
     "logging": {
       "dependency": "transitive",
@@ -1334,11 +1393,11 @@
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
@@ -1371,12 +1430,22 @@
       "source": "hosted",
       "version": "1.0.0"
     },
+    "material_ui": {
+      "dependency": "direct main",
+      "description": {
+        "name": "material_ui",
+        "sha256": "98ab9eda579ecae623e4b376c603035c5def78ce706f735f30bd632af5814695",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.6.0"
+    },
     "media_kit": {
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "version_1.2.5",
-        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
+        "ref": "native",
+        "resolved-ref": "73771ec38176be2d984a3049c28177bce23b54a0",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1386,8 +1455,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "version_1.2.5",
-        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
+        "ref": "native",
+        "resolved-ref": "73771ec38176be2d984a3049c28177bce23b54a0",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1397,8 +1466,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "version_1.2.5",
-        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
+        "ref": "native",
+        "resolved-ref": "73771ec38176be2d984a3049c28177bce23b54a0",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1428,8 +1497,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "version_1.2.5",
-        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
+        "ref": "native",
+        "resolved-ref": "73771ec38176be2d984a3049c28177bce23b54a0",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1439,8 +1508,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "version_1.2.5",
-        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
+        "ref": "native",
+        "resolved-ref": "73771ec38176be2d984a3049c28177bce23b54a0",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1450,8 +1519,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "media_kit_native_event_loop",
-        "ref": "version_1.2.5",
-        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
+        "ref": "native",
+        "resolved-ref": "73771ec38176be2d984a3049c28177bce23b54a0",
         "url": "https://github.com/My-Responsitories/media-kit.git"
       },
       "source": "git",
@@ -1461,42 +1530,32 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "version_1.2.5",
-        "resolved-ref": "deac6b62569584b6a5e28e6c60c187a0a7281b3a",
-        "url": "https://github.com/My-Responsitories/media-kit.git"
+        "ref": "native",
+        "resolved-ref": "fd8421d21eade4d6d12de137fa7df902fec20292",
+        "url": "https://github.com/bggRGjQaUbCoE/media-kit.git"
       },
       "source": "git",
       "version": "1.2.5"
     },
-    "menu_base": {
-      "dependency": "transitive",
-      "description": {
-        "name": "menu_base",
-        "sha256": "820368014a171bd1241030278e6c2617354f492f5c703d7b7d4570a6b8b84405",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.1"
-    },
     "meta": {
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
       "dependency": "direct main",
       "description": {
         "name": "mime",
-        "sha256": "41a20518f0cb1256669420fdba0cd90d21561e560ac240f26ef8322e45bb7ed6",
+        "sha256": "bd47de35f07e27267e69c8c8b22edf9473bfee170a60d60fcc93730c5144b7f6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.1.0"
     },
     "native_device_orientation": {
       "dependency": "direct main",
@@ -1509,6 +1568,36 @@
       "source": "git",
       "version": "2.0.5"
     },
+    "native_toolchain_c": {
+      "dependency": "transitive",
+      "description": {
+        "name": "native_toolchain_c",
+        "sha256": "90eaad8059ebc2004a63810a4696ea9acdb02473e47ed3b6b3bafb100ac77e31",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.19.5"
+    },
+    "nativeapi": {
+      "dependency": "transitive",
+      "description": {
+        "name": "nativeapi",
+        "sha256": "c4625e81f5ce2f4a9044c0ec1bdb38355119ffcf89e24eb20ae9fc5027a01e59",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.2"
+    },
+    "nativeapi_flutter": {
+      "dependency": "transitive",
+      "description": {
+        "name": "nativeapi_flutter",
+        "sha256": "4feaa68cb5c4fc3b2eeaee1a25e56e2d092178e1c59516d9db5dd34940dcf36c",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.2"
+    },
     "nm": {
       "dependency": "transitive",
       "description": {
@@ -1523,41 +1612,42 @@
       "dependency": "transitive",
       "description": {
         "name": "objective_c",
-        "sha256": "6cb691c686fa2838c6deb34980d426145c2a5d537491cb83d463c33cdbc726ed",
+        "sha256": "5c80c2ad6e2c0397de5db38c6d653e69616a3397e13aa7633bf39eb668f2041b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.4.1"
+      "version": "9.6.2"
     },
     "octo_image": {
       "dependency": "transitive",
       "description": {
-        "name": "octo_image",
-        "sha256": "34faa6639a78c7e3cbe79be6f9f96535867e879748ade7d17c9b1ae7536293bd",
-        "url": "https://pub.dev"
+        "path": ".",
+        "ref": "dev",
+        "resolved-ref": "78472680933ac632e2f1ee1eb5994ca2951d562c",
+        "url": "https://github.com/bggRGjQaUbCoE/octo_image.git"
       },
-      "source": "hosted",
-      "version": "2.1.0"
+      "source": "git",
+      "version": "2.1.2"
     },
     "package_config": {
       "dependency": "transitive",
       "description": {
         "name": "package_config",
-        "sha256": "f096c55ebb7deb7e384101542bfba8c52696c1b56fca2eb62827989ef2353bbc",
+        "sha256": "ffcf4cf3d6c0b74ac43708d9f56625506e8a68aa935abe9d267a7330f320eb5d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "3.0.0"
     },
     "package_info_plus": {
       "dependency": "direct main",
       "description": {
         "name": "package_info_plus",
-        "sha256": "f5c435dc0e0d461e5b32471a870f769b6a1cc46930637efe24fbc535314e78ad",
+        "sha256": "73ef2cd5c11a7548f9b7f6fc2a4f6113de2e64aa2a70de63feede95548822908",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "10.2.0"
+      "version": "10.2.2"
     },
     "package_info_plus_platform_interface": {
       "dependency": "transitive",
@@ -1653,51 +1743,51 @@
       "dependency": "direct main",
       "description": {
         "name": "permission_handler_android",
-        "sha256": "1e3bc410ca1bf84662104b100eb126e066cb55791b7451307f9708d4007350e6",
+        "sha256": "b1ce660f4d0dcaffdf2605a19544c129fb5adda4e6fd039992ae356c4e437039",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.0.1"
+      "version": "14.1.0"
     },
     "permission_handler_apple": {
       "dependency": "direct main",
       "description": {
         "name": "permission_handler_apple",
-        "sha256": "79dfa1df734798aa3cfdad166d3a3698c206d8813de13516ea1071b5d7e2f420",
+        "sha256": "066bbbc60031b63b916a3871e7bb4b6a8c5e7cec8146dafec53d1da304eff0a5",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.4.10"
+      "version": "9.6.2"
     },
     "permission_handler_platform_interface": {
       "dependency": "direct main",
       "description": {
         "name": "permission_handler_platform_interface",
-        "sha256": "eb99b295153abce5d683cac8c02e22faab63e50679b937fa1bf67d58bb282878",
+        "sha256": "ed86a61c190258fdd65de395ea0632822e3415c1faec38eae0c31b479c28a531",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.3.0"
+      "version": "4.4.1"
     },
     "petitparser": {
       "dependency": "transitive",
       "description": {
         "name": "petitparser",
-        "sha256": "91bd59303e9f769f108f8df05e371341b15d59e995e6806aefab827b58336675",
+        "sha256": "2f1564aadb14215e478563b5406cb80729d022158c01dc50c96013c2f7eb4790",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.0.2"
+      "version": "7.1.0"
     },
     "platform": {
       "dependency": "transitive",
       "description": {
         "name": "platform",
-        "sha256": "5d6b1b0036a5f331ebc77c850ebc8506cbc1e9416c27e59b439f917a902a4984",
+        "sha256": "a36d119c13416516a7b5913fbe8af8531e11633d784c550b2125f76c758524ec",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.6"
+      "version": "3.2.0"
     },
     "plugin_platform_interface": {
       "dependency": "transitive",
@@ -1723,21 +1813,21 @@
       "dependency": "transitive",
       "description": {
         "name": "pool",
-        "sha256": "978783255c543aa3586a1b3c21f6e9d720eb315376a915872c61ef8b5c20177d",
+        "sha256": "4177f68c237ea2128d1bee66ac17b2ce05ba3dbaafcbdd54c5d40a39d0b6b11c",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.2"
+      "version": "1.5.3"
     },
     "posix": {
       "dependency": "transitive",
       "description": {
         "name": "posix",
-        "sha256": "185ef7606574f789b40f289c233efa52e96dead518aed988e040a10737febb07",
+        "sha256": "bc1bad54ad2b735816e31f8d4600cfde6c7839975085ddfbca48b6c9f7c4044e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.5.0"
+      "version": "6.5.2"
     },
     "pretty_qr_code": {
       "dependency": "direct main",
@@ -1749,35 +1839,45 @@
       "source": "hosted",
       "version": "3.6.0"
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
     "protobuf": {
       "dependency": "direct main",
       "description": {
         "name": "protobuf",
-        "sha256": "75ec242d22e950bdcc79ee38dd520ce4ee0bc491d7fadc4ea47694604d22bf06",
+        "sha256": "13b6717366aa7ec3792dd62c19c7d33a785708224365f2db23c5ca01f1c1a0f2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.0.0"
+      "version": "6.1.0"
     },
     "pub_semver": {
       "dependency": "transitive",
       "description": {
         "name": "pub_semver",
-        "sha256": "5bfcf68ca79ef689f8990d1160781b4bad40a3bd5e5218ad4076ddb7f4081585",
+        "sha256": "261236774e8b1d69cfc6b9eabbc96c40f25e7a2d6b171f3385d4f65d5734fb24",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
+      "version": "2.2.1"
     },
     "pubspec_parse": {
       "dependency": "transitive",
       "description": {
         "name": "pubspec_parse",
-        "sha256": "0560ba233314abbed0a48a2956f7f022cce7c3e1e73df540277da7544cad4082",
+        "sha256": "c38b81cbf34450b67e0265d73433569d12e34782e30ed769c9cc99c9d5f2e796",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.0"
+      "version": "1.6.0"
     },
     "qr": {
       "dependency": "transitive",
@@ -1803,11 +1903,11 @@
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
     "rxdart": {
       "dependency": "transitive",
@@ -1913,51 +2013,51 @@
       "dependency": "direct main",
       "description": {
         "name": "share_plus",
-        "sha256": "9eee8283462d91a7a1c8bdb67d08874abd75a2f8fae3bc0ca033035e375fb3d8",
+        "sha256": "db40767f130189d53f3ae8a6393c217ff4a492da1baff718a9873679c0c00224",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "13.2.0"
+      "version": "13.3.1"
     },
     "share_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "share_plus_platform_interface",
-        "sha256": "7f7ae28cf400d13f811e297ff37742dba83b79e0a6f5dce14eec0248274e6ce9",
+        "sha256": "365ef7379fc22507256adda3385152942ffce08935452bc972c2e52a0bebae41",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "7.1.0"
+      "version": "7.2.0"
     },
     "shared_preferences": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences",
-        "sha256": "c3025c5534b01739267eb7d76959bbc25a6d10f6988e1c2a3036940133dd10bf",
+        "sha256": "1e85e0dccf5b4a016077fea7dfbb4a7cb39c759ac1596fcf60c06deadb7da91f",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.5"
+      "version": "2.5.6"
     },
     "shared_preferences_android": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_android",
-        "sha256": "93ae5884a9df5d3bb696825bceb3a17590754548b5d740eba51500afc8d088f5",
+        "sha256": "1e12aafe408aa50da80edfd679a2a6bf63ba7ab37c7fa98286da459a757b3399",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.4.26"
+      "version": "2.4.28"
     },
     "shared_preferences_foundation": {
       "dependency": "transitive",
       "description": {
         "name": "shared_preferences_foundation",
-        "sha256": "4e7eaffc2b17ba398759f1151415869a34771ba11ebbccd1b0145472a619a64f",
+        "sha256": "2ec3934efa51e46117f23031cc141b8fc878e8525b94ec1ea4f7f586cf1b47ea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.5.6"
+      "version": "2.5.7"
     },
     "shared_preferences_linux": {
       "dependency": "transitive",
@@ -2019,16 +2119,6 @@
       "source": "hosted",
       "version": "3.0.0"
     },
-    "shortid": {
-      "dependency": "transitive",
-      "description": {
-        "name": "shortid",
-        "sha256": "d0b40e3dbb50497dad107e19c54ca7de0d1a274eb9b4404991e443dadb9ebedb",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.1.2"
-    },
     "sky_engine": {
       "dependency": "transitive",
       "description": "flutter",
@@ -2049,11 +2139,11 @@
       "dependency": "transitive",
       "description": {
         "name": "stack_trace",
-        "sha256": "8b27215b45d22309b5cddda1aa2b19bdfec9df0e765f2de506401c071d38d1b1",
+        "sha256": "277654b3034d17ac6f9f1cb5595db011b1d5d41e8806866db28e0abaa101c490",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.12.1"
+      "version": "1.12.2"
     },
     "stream_channel": {
       "dependency": "transitive",
@@ -2069,11 +2159,11 @@
       "dependency": "direct main",
       "description": {
         "name": "stream_transform",
-        "sha256": "ad47125e588cfd37a9a7f86c7d6356dde8dfe89d071d293f80ca9e9273a33871",
+        "sha256": "a00e5f18bffc764f923e7dec1038527f7fe7a1791361a7117f0358193f13d53a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.1.1"
+      "version": "2.1.2"
     },
     "string_scanner": {
       "dependency": "transitive",
@@ -2100,11 +2190,11 @@
       "dependency": "direct main",
       "description": {
         "name": "synchronized",
-        "sha256": "93b153dcb6a26dcddee6ca087dd634b53e38c10b5aa163e8e49501a776456153",
+        "sha256": "397b146f97613b83d84bdccb439bc8d0f3aebb6c1d14a9641e6f24201c490b2d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.4.1"
+      "version": "3.4.2"
     },
     "term_glyph": {
       "dependency": "transitive",
@@ -2120,21 +2210,21 @@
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
       "description": {
         "name": "tray_manager",
-        "sha256": "1a659b08baa6e9b91ef8ce16eda37740de398be1c4cf322b8a1ddfef25c68c5a",
+        "sha256": "4be089ac5fbca1c1724ea2b28a4827ff84f217956558d4eaf9441fd231c160a0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.5.3"
+      "version": "0.8.0"
     },
     "typed_data": {
       "dependency": "transitive",
@@ -2170,51 +2260,51 @@
       "dependency": "direct main",
       "description": {
         "name": "url_launcher",
-        "sha256": "f6a7e5c4835bb4e3026a04793a4199ca2d14c739ec378fdfe23fc8075d0439f8",
+        "sha256": "e8cc955c97e06df9879140a1fe301f3d493f01b7c62dec7f46834be31d7e9fda",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.2"
+      "version": "6.3.3"
     },
     "url_launcher_android": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_android",
-        "sha256": "b413d49b73867ac08dd2f9890efd3cc11f2a0e577618d50843440a1fb3776c32",
+        "sha256": "611e87fb320b70d1dd721dc46af89c98aceccea9b31fde49e084591414e0c610",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.32"
+      "version": "6.3.33"
     },
     "url_launcher_ios": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_ios",
-        "sha256": "580fe5dfb51671ae38191d316e027f6b76272b026370708c2d898799750a02b0",
+        "sha256": "8faa1aab294f1ab4040b43660c887b0418d5fa4f0cffef76a484e6aa1092eb4a",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.4.1"
+      "version": "6.4.2"
     },
     "url_launcher_linux": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_linux",
-        "sha256": "d5e14138b3bc193a0f63c10a53c94b91d399df0512b1f29b94a043db7482384a",
+        "sha256": "10f86fef4c2c43563fa6c211ff9cf757adf4d3ab762c56bd430664a947d70cd0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.2"
+      "version": "3.2.3"
     },
     "url_launcher_macos": {
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_macos",
-        "sha256": "368adf46f71ad3c21b8f06614adb38346f193f3a59ba8fe9a2fd74133070ba18",
+        "sha256": "5e835a3b869c2d70325349c81c5a45c28e20791265b67b2669da6b08c5cd5201",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.2.5"
+      "version": "3.2.6"
     },
     "url_launcher_platform_interface": {
       "dependency": "transitive",
@@ -2240,31 +2330,31 @@
       "dependency": "transitive",
       "description": {
         "name": "url_launcher_windows",
-        "sha256": "712c70ab1b99744ff066053cbe3e80c73332b38d46e5e945c98689b2e66fc15f",
+        "sha256": "6c5ad3f22cd4c38e089b81963b3cd7bb83b111b2df5dce008bb066162f42e429",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.5"
+      "version": "3.1.6"
     },
     "uuid": {
       "dependency": "direct main",
       "description": {
         "name": "uuid",
-        "sha256": "1fef9e8e11e2991bb773070d4656b7bd5d850967a2456cfc83cf47925ba79489",
+        "sha256": "9b129329f58692f6e6578329498a8fe9fbe98f090beb764ffbb8ee2eadd01dcd",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.3"
+      "version": "4.6.0"
     },
     "vector_graphics": {
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics",
-        "sha256": "2306c03da2ba81724afeb589c351ebbc0aa7d86005925be8f8735856dbe5e42d",
+        "sha256": "9d0e3b9cb16542ad660daee871e726a10d13a93b7b5391677c3160e8f5e83935",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.2"
+      "version": "1.2.3"
     },
     "vector_graphics_codec": {
       "dependency": "transitive",
@@ -2280,61 +2370,51 @@
       "dependency": "transitive",
       "description": {
         "name": "vector_graphics_compiler",
-        "sha256": "142a9146f447d15b10bdc00e21d5f4d83e5b32bb5f8f8f5a04c75311344923a3",
+        "sha256": "4dca4feb77dc3ec7f6e27e49c53241eb8217f55e4f9b12599a27f8903bca5682",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.2.6"
+      "version": "1.3.0"
     },
     "vector_math": {
       "dependency": "direct main",
       "description": {
         "name": "vector_math",
-        "sha256": "d530bd74fea330e6e364cda7a85019c434070188383e1cd8d9777ee586914c5b",
+        "sha256": "92b9910f66ed1057fd4da7b040ae7c74cafacf885bdc81be496928d5049b032d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.0"
-    },
-    "visibility_detector": {
-      "dependency": "transitive",
-      "description": {
-        "name": "visibility_detector",
-        "sha256": "dd5cc11e13494f432d15939c3aa8ae76844c42b723398643ce9addb88a5ed420",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "0.4.0+2"
+      "version": "2.4.3"
     },
     "vm_service": {
       "dependency": "transitive",
       "description": {
         "name": "vm_service",
-        "sha256": "0016aef94fc66495ac78af5859181e3f3bf2026bd8eecc72b9565601e19ab360",
+        "sha256": "5f37239c4851efcef929cea7824e76df7f2f0970aef85d66bbc430afa40e72f0",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "15.2.0"
+      "version": "15.3.0"
     },
     "wakelock_plus": {
       "dependency": "direct main",
       "description": {
         "name": "wakelock_plus",
-        "sha256": "824c5bba0f800e86d32e57d3d1843c531f090005cc89d9a837933e6601093d53",
+        "sha256": "22b3e7e937721de70e63c85e7139f4ac781dc22863b9262431a53ac030eb074b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.6.1"
+      "version": "1.8.0"
     },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "wakelock_plus_platform_interface",
-        "sha256": "b13f99e992e7ae6a152e16c5559d3c07ff445b13330192662494e614ca3e7d7b",
+        "sha256": "764c25504562abc8ac3406f5d175f126b276e6ba916c7c2675690b73368ca384",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.5.1"
+      "version": "1.7.0"
     },
     "watcher": {
       "dependency": "transitive",
@@ -2346,16 +2426,6 @@
       "source": "hosted",
       "version": "1.2.1"
     },
-    "waterfall_flow": {
-      "dependency": "direct main",
-      "description": {
-        "name": "waterfall_flow",
-        "sha256": "e7ab5728fe536e53cf4b8ea97128112ad18c7f1d797d91f073bf396fa6910181",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.1.1"
-    },
     "web": {
       "dependency": "transitive",
       "description": {
@@ -2401,11 +2471,11 @@
       "dependency": "direct main",
       "description": {
         "name": "win32",
-        "sha256": "ba6f4bba816c8d7e3c1580e170f3786d216951cc6b94babc3b814c08d2cb2738",
+        "sha256": "a0b93865d5644f11cf6a8c3f6db909f1ec168958b5805f6cc684adea957cd63d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "6.3.0"
+      "version": "6.4.0"
     },
     "win32_registry": {
       "dependency": "transitive",
@@ -2428,6 +2498,16 @@
       "source": "git",
       "version": "0.5.2"
     },
+    "windows_file_picker": {
+      "dependency": "transitive",
+      "description": {
+        "name": "windows_file_picker",
+        "sha256": "18452aa293de3b6961c6d05b0e71b4be7bb90c67635abdd3aa5c4e75dd875072",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.0.1"
+    },
     "xdg_directories": {
       "dependency": "transitive",
       "description": {
@@ -2452,15 +2532,15 @@
       "dependency": "transitive",
       "description": {
         "name": "yaml",
-        "sha256": "b9da305ac7c39faa3f030eccd175340f968459dae4af175130b3fc47e40d76ce",
+        "sha256": "f67cdd8e07d3c6329146aaef1ba043542b3134c12489f553ca9a7435d1068aea",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.1.3"
+      "version": "3.1.4"
     }
   },
   "sdks": {
-    "dart": ">=3.12.0 <4.0.0",
-    "flutter": "3.44.6"
+    "dart": ">=3.13.0 <4.0.0",
+    "flutter": "3.47.7"
   }
 }
diff --git a/pkgs/by-name/pi/piliplus/src-info.json b/pkgs/by-name/pi/piliplus/src-info.json
index 9a44f6e54704..d85c3499182b 100644
--- a/pkgs/by-name/pi/piliplus/src-info.json
+++ b/pkgs/by-name/pi/piliplus/src-info.json
@@ -1,6 +1,6 @@
 {
-  "rev": "c1aeaca09e24f67e75685c7744fd1aa0a94b439a",
-  "revCount": 5109,
-  "commitDate": 1783828861,
-  "hash": "sha256-sAbme6nTaamIanTHuqbKDou2CE/SgYofflrw1F5WlC4="
+  "rev": "b2d6a5befb6dd292b9f7ad98794f3620f6dfb818",
+  "revCount": 5472,
+  "commitDate": 1791637291,
+  "hash": "sha256-PrXUQdEZUMNkTzaS7gGgQTrRWcF+4a0tFSpWqLwaubI="
 }
