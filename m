From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bazel_7: 7.6.0 -> 7.7.1
Date: Thu, 25 Dec 2025 04:56:34 +0000
Message-ID: <474010.patch.a563d2318b4b@nixpkgs.nixlore.dev>
In-Reply-To: <474010@nixpkgs.nixlore.dev>
References: <474010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474010/commits/a563d2318b4bc7f07d44d118094183cb8ac41f97
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel_7/package.nix         | 31 +++++++++++----------
 pkgs/by-name/ba/bazel_7/xcode_locator.patch | 13 ---------
 2 files changed, 17 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/ba/bazel_7/xcode_locator.patch

diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
index a30d5ad78086..b8b82df78c09 100644
--- a/pkgs/by-name/ba/bazel_7/package.nix
+++ b/pkgs/by-name/ba/bazel_7/package.nix
@@ -43,7 +43,7 @@
   # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
   # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
   enableNixHacks ? false,
-  version ? "7.6.0",
+  version ? "7.7.1",
 }:
 
 let
@@ -51,7 +51,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    hash = "sha256-eQKNB38G8ziDuorzoj5Rne/DZQL22meVLrdK0z7B2FI=";
+    hash = "sha256-YYGzVwwvZX2YmxFB+wwaCOtfCBBspXfcfcUufQI4N5o=";
   };
 
   defaultShellUtils =
@@ -108,24 +108,24 @@ let
       if stdenv.hostPlatform.system == "x86_64-linux" then
         fetchurl {
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-x86_64";
-          hash = "sha256-94KFvsS7fInXFTQZPzMq6DxnHQrRktljwACyAz8adSw=";
+          hash = "sha256-Rym9S7ZEPXeUDYDtWQPDIvJU9Q1SWqBrfcGI/9Hc6Xg=";
         }
       else if stdenv.hostPlatform.system == "aarch64-linux" then
         fetchurl {
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-arm64";
-          hash = "sha256-wfuZLSHa77wr0A4ZLF5DqH7qyOljYNXM2a5imoS+nGQ";
+          hash = "sha256-8cFuQA/cSRzMBH5WicXoXkXSrO+s4QhdFgWq86UFQ4M=";
         }
       else if stdenv.hostPlatform.system == "x86_64-darwin" then
         fetchurl {
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-darwin-x86_64";
-          hash = "sha256-qAb9s6R5+EbqVfWHUT7sk1sOrbDEPv4EhgXH7nC46Zw=";
+          hash = "sha256-hYKupe4tjQRIu9oQ/XA0c02xohy+TqNRoQASuWmqXTE=";
         }
-      else
+      else if stdenv.hostPlatform.system == "aarch64-darwin" then
         fetchurl {
-          # stdenv.hostPlatform.system == "aarch64-darwin"
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-darwin-arm64";
-          hash = "sha256-4bRp4OvkRIvhpZ2r/eFJdwrByECHy3rncDEM1tClFYo=";
-        };
+          hash = "sha256-/ooe6QZOlK+uB1wN1O+0U9ucE3O53xL+y/+EedQI6wg=";
+        }
+      else (throw "Unsupported system by bazelBootstrap: ${stdenv.hostPlatform.system}");
 
     nativeBuildInputs = defaultShellUtils;
     buildInputs = [
@@ -361,11 +361,6 @@ stdenv.mkDerivation rec {
     # I do not know yet how to allow IOPMAssertion{CreateWithName,Release}
     ./darwin_sleep.patch
 
-    # Fix DARWIN_XCODE_LOCATOR_COMPILE_COMMAND by removing multi-arch support.
-    # Nixpkgs toolcahins do not support that (yet?) and get confused.
-    # Also add an explicit /usr/bin prefix that will be patched below.
-    ./xcode_locator.patch
-
     # On Darwin, the last argument to gcc is coming up as an empty string. i.e: ''
     # This is breaking the build of any C target. This patch removes the last
     # argument if it's found to be an empty string.
@@ -436,6 +431,9 @@ stdenv.mkDerivation rec {
         sedVerbose compile.sh \
           -e "/bazel_build /a\  --macos_sdk_version=${stdenv.hostPlatform.darwinMinVersion} \\\\" \
 
+        # Fix DARWIN_XCODE_LOCATOR_COMPILE_COMMAND by removing multi-arch support.
+        substituteInPlace tools/osx/BUILD \
+          --replace-fail "-framework Foundation -arch arm64 -arch x86_64" "-framework Foundation"
       '';
 
       genericPatches = ''
@@ -590,6 +588,11 @@ stdenv.mkDerivation rec {
     # executable name, version checks should work fine
     export EMBED_LABEL="${version}- (@non-git)"
 
+    # bootstrap bazel doesn't set correct bazel_version for bazel_features by default
+    # https://github.com/bazelbuild/bazel/issues/27401
+    # https://github.com/bazelbuild/bazel/issues/27474
+    export BAZEL_DEV_VERSION_OVERRIDE="${version}"
+
     echo "Stage 1 - Running bazel bootstrap script"
     ${bash}/bin/bash ./bazel_src/compile.sh
 
diff --git a/pkgs/by-name/ba/bazel_7/xcode_locator.patch b/pkgs/by-name/ba/bazel_7/xcode_locator.patch
deleted file mode 100644
index c954de9d9e2a..000000000000
--- a/pkgs/by-name/ba/bazel_7/xcode_locator.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/tools/osx/BUILD
-+++ b/tools/osx/BUILD
-@@ -28,8 +28,8 @@ exports_files([
- 
- DARWIN_XCODE_LOCATOR_COMPILE_COMMAND = """
-   /usr/bin/xcrun --sdk macosx clang -mmacosx-version-min=10.13 -fobjc-arc -framework CoreServices \
--      -framework Foundation -arch arm64 -arch x86_64 -Wl,-no_adhoc_codesign -Wl,-no_uuid -o $@ $< && \
-+      -framework Foundation                          -Wl,-no_adhoc_codesign -Wl,-no_uuid -o $@ $< && \
--  env -i codesign --identifier $@ --force --sign - $@
-+  /usr/bin/env -i /usr/bin/codesign --identifier $@ --force --sign - $@
- """
- 
- genrule(
