From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oneanime: refactor
Date: Fri, 10 Oct 2025 10:40:11 +0000
Message-ID: <450646.patch.9276906327b3@nixpkgs.nixlore.dev>
In-Reply-To: <450646@nixpkgs.nixlore.dev>
References: <450646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450646/commits/9276906327b3aa96394d82664c9f212a8fb01762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/oneanime/gitHashes.json      |  10 ++
 pkgs/by-name/on/oneanime/package.nix         | 114 +++++++++----------
 pkgs/by-name/on/oneanime/update-gitHashes.py |  51 +++++++++
 3 files changed, 112 insertions(+), 63 deletions(-)
 create mode 100644 pkgs/by-name/on/oneanime/gitHashes.json
 create mode 100755 pkgs/by-name/on/oneanime/update-gitHashes.py

diff --git a/pkgs/by-name/on/oneanime/gitHashes.json b/pkgs/by-name/on/oneanime/gitHashes.json
new file mode 100644
index 000000000000..25203713d941
--- /dev/null
+++ b/pkgs/by-name/on/oneanime/gitHashes.json
@@ -0,0 +1,10 @@
+{
+  "media_kit": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
+  "media_kit_libs_android_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
+  "media_kit_libs_ios_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
+  "media_kit_libs_linux": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
+  "media_kit_libs_macos_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
+  "media_kit_libs_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
+  "media_kit_libs_windows_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg=",
+  "media_kit_video": "sha256-N6QoktM8u9NYF8MAXLsxM9RlV8nICM4NbnmABHTRkZg="
+}
diff --git a/pkgs/by-name/on/oneanime/package.nix b/pkgs/by-name/on/oneanime/package.nix
index f6dcac455da8..3e7e590b98a0 100644
--- a/pkgs/by-name/on/oneanime/package.nix
+++ b/pkgs/by-name/on/oneanime/package.nix
@@ -1,36 +1,33 @@
 {
   lib,
+  stdenv,
+  buildGoModule,
+  flutter332,
   fetchFromGitHub,
-  flutter329,
   autoPatchelfHook,
-  makeDesktopItem,
-  copyDesktopItems,
+  desktop-file-utils,
   alsa-lib,
-  libepoxy,
-  libpulseaudio,
   libdrm,
+  libepoxy,
   libgbm,
-  buildGoModule,
-  stdenv,
+  libpulseaudio,
   mpv-unwrapped,
-  mpv,
   mimalloc,
   runCommand,
-  yq,
-  oneanime,
+  yq-go,
   _experimental-update-script-combinators,
-  gitUpdater,
+  nix-update-script,
 }:
 
 let
-  libopencc = buildGoModule rec {
+  libopencc = buildGoModule (finalAttrs: {
     pname = "libopencc";
     version = "1.0.0";
 
     src = fetchFromGitHub {
       owner = "Predidit";
       repo = "open_chinese_convert_bridge";
-      tag = version;
+      tag = finalAttrs.version;
       hash = "sha256-kC5+rIBOcwn9POvQlKEzuYKKcbhuqVs+pFd4JSFgINQ=";
     };
 
@@ -39,7 +36,7 @@ let
     buildPhase = ''
       runHook preBuild
 
-      go build -buildmode=c-shared -o ./libopencc.so
+      go build -buildmode=c-shared -o libopencc.so
 
       runHook postBuild
     '';
@@ -47,19 +44,17 @@ let
     installPhase = ''
       runHook preInstall
 
-      install -Dm0755 ./libopencc.so $out/lib/libopencc.so
+      install -D --mode=0644 libopencc.so --target-directory $out/lib
 
       runHook postInstall
     '';
 
     meta = {
       homepage = "https://github.com/Predidit/open_chinese_convert_bridge";
-      license = with lib.licenses; [ gpl3Plus ];
+      license = lib.licenses.gpl3Plus;
     };
-  };
-in
-flutter329.buildFlutterApplication rec {
-  pname = "oneanime";
+  });
+
   version = "1.4.1";
 
   src = fetchFromGitHub {
@@ -68,24 +63,19 @@ flutter329.buildFlutterApplication rec {
     tag = version;
     hash = "sha256-VZdqbdKxzfGlS27WUSvSR2x7wU8uYMkWRU9QvxW22uQ=";
   };
+in
+flutter332.buildFlutterApplication {
+  pname = "oneanime";
+  inherit version src;
+
+  postPatch = ''
+    substituteInPlace lib/pages/init_page.dart \
+      --replace-fail "lib/opencc.so" "${libopencc}/lib/libopencc.so"
+  '';
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  gitHashes =
-    let
-      media_kit-hash = "sha256-NTnEmU873mzB9YuD6hhRXKfF1WWGPjqvmvAH5ULayxI=";
-    in
-    {
-      flutter_open_chinese_convert = "sha256-uRPBBB5RUd8fiFaM8dg9Th2tvQYwnbsQrsiDSPMm5kk=";
-      media_kit = media_kit-hash;
-      media_kit_libs_android_video = media_kit-hash;
-      media_kit_libs_ios_video = media_kit-hash;
-      media_kit_libs_linux = media_kit-hash;
-      media_kit_libs_macos_video = media_kit-hash;
-      media_kit_libs_video = media_kit-hash;
-      media_kit_libs_windows_video = media_kit-hash;
-      media_kit_video = media_kit-hash;
-    };
+  gitHashes = lib.importJSON ./gitHashes.json;
 
   customSourceBuilders = {
     # unofficial media_kit_libs_linux
@@ -120,8 +110,8 @@ flutter329.buildFlutterApplication rec {
         postPatch = ''
           sed -i '/set(LIBMPV_ZIP_URL/,/if(MEDIA_KIT_LIBS_AVAILABLE)/{//!d; /set(LIBMPV_ZIP_URL/d}' media_kit_video/linux/CMakeLists.txt
           sed -i '/if(MEDIA_KIT_LIBS_AVAILABLE)/i set(LIBMPV_HEADER_UNZIP_DIR "${mpv-unwrapped.dev}/include/mpv")' media_kit_video/linux/CMakeLists.txt
-          sed -i '/if(MEDIA_KIT_LIBS_AVAILABLE)/i set(LIBMPV_PATH "${mpv}/lib")' media_kit_video/linux/CMakeLists.txt
-          sed -i '/if(MEDIA_KIT_LIBS_AVAILABLE)/i set(LIBMPV_UNZIP_DIR "${mpv}/lib")' media_kit_video/linux/CMakeLists.txt
+          sed -i '/if(MEDIA_KIT_LIBS_AVAILABLE)/i set(LIBMPV_PATH "${mpv-unwrapped}/lib")' media_kit_video/linux/CMakeLists.txt
+          sed -i '/if(MEDIA_KIT_LIBS_AVAILABLE)/i set(LIBMPV_UNZIP_DIR "${mpv-unwrapped}/lib")' media_kit_video/linux/CMakeLists.txt
         '';
 
         installPhase = ''
@@ -134,52 +124,50 @@ flutter329.buildFlutterApplication rec {
       };
   };
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "oneanime";
-      exec = "oneanime";
-      icon = "oneanime";
-      desktopName = "oneAnime";
-    })
-  ];
-
   nativeBuildInputs = [
     autoPatchelfHook
-    copyDesktopItems
+    desktop-file-utils
   ];
 
   buildInputs = [
     alsa-lib
-    libepoxy
-    libpulseaudio
     libdrm
+    libepoxy
     libgbm
-    mpv
+    libpulseaudio
+    mpv-unwrapped
   ];
 
-  postPatch = ''
-    substituteInPlace lib/pages/init_page.dart \
-      --replace-fail "lib/opencc.so" "${libopencc}/lib/libopencc.so"
-  '';
-
   postInstall = ''
-    ln -snf ${mpv}/lib/libmpv.so.2 $out/app/oneanime/lib/libmpv.so.2
-    install -Dm0644 assets/images/logo/logo_android_2.png  $out/share/pixmaps/oneanime.png
+    ln --symbolic --no-dereference --force ${mpv-unwrapped}/lib/libmpv.so.2 $out/app/oneanime/lib/libmpv.so.2
+    install -D --mode=0644 assets/images/logo/logo_android_2.png  $out/share/pixmaps/oneanime.png
+    desktop-file-edit oneAnime.desktop \
+      --set-key="Icon" --set-value="oneanime"
+    install -D --mode=0644 oneAnime.desktop --target-directory $out/share/applications
   '';
 
   passthru = {
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          nativeBuildInputs = [ yq ];
-          inherit (oneanime) src;
+          inherit src;
+          nativeBuildInputs = [ yq-go ];
         }
         ''
-          cat $src/pubspec.lock | yq > $out
+          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
         '';
     updateScript = _experimental-update-script-combinators.sequence [
-      (gitUpdater { })
-      (_experimental-update-script-combinators.copyAttrOutputToFile "oneanime.pubspecSource" ./pubspec.lock.json)
+      (nix-update-script { })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "oneanime.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
+      {
+        command = [ ./update-gitHashes.py ];
+        supportedFeatures = [ ];
+      }
     ];
   };
 
@@ -187,7 +175,7 @@ flutter329.buildFlutterApplication rec {
     description = "Anime1 third-party client with bullet screen";
     homepage = "https://github.com/Predidit/oneAnime";
     mainProgram = "oneanime";
-    license = with lib.licenses; [ gpl3Plus ];
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/on/oneanime/update-gitHashes.py b/pkgs/by-name/on/oneanime/update-gitHashes.py
new file mode 100755
index 000000000000..ffa6feb66653
--- /dev/null
+++ b/pkgs/by-name/on/oneanime/update-gitHashes.py
@@ -0,0 +1,51 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3 nix-prefetch-git
+
+import json
+import subprocess
+import sys
+from pathlib import Path
+
+THIS_FOLDER = Path(__file__).parent.resolve()
+PUBSPEC_LOCK = THIS_FOLDER / "pubspec.lock.json"
+GIT_HASHES = THIS_FOLDER / "gitHashes.json"
+
+
+def fetch_git_hash(url: str, rev: str) -> str:
+    result = subprocess.run(
+        ["nix-prefetch-git", "--url", url, "--rev", rev],
+        capture_output=True,
+        text=True,
+        check=True,
+    )
+    return json.loads(result.stdout)["hash"]
+
+
+def main() -> None:
+    if not PUBSPEC_LOCK.exists():
+        sys.exit(1)
+    try:
+        data = json.loads(PUBSPEC_LOCK.read_text())
+    except json.JSONDecodeError:
+        sys.exit(1)
+    output: dict[str, str] = {}
+    for name, info in data.get("packages", {}).items():
+        if info.get("source") != "git":
+            continue
+        desc = info.get("description")
+        if not isinstance(desc, dict):
+            continue
+        url = desc.get("url")
+        rev = desc.get("resolved-ref")
+        if not (isinstance(url, str) and isinstance(rev, str)):
+            continue
+        try:
+            package_hash = fetch_git_hash(url, rev)
+        except subprocess.CalledProcessError:
+            continue
+        output[name] = package_hash
+    GIT_HASHES.write_text(json.dumps(output, indent=2) + "\n")
+
+
+if __name__ == "__main__":
+    main()
