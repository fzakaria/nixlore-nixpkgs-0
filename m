From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] bazel_7: 7.6.0 -> 7.7.2
Date: Fri, 31 Oct 2025 18:53:33 +0000
Message-ID: <457326.patch.7b642e796011@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/7b642e7960117d566a44e7b2c019da47f97dd63c
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
https://github.com/bazelbuild/bazel/releases/tag/7.7.0
https://github.com/bazelbuild/bazel/releases/tag/7.7.1
https://github.com/bazelbuild/bazel/releases/tag/7.7.2

Drop the gcc 15 header fix, which 7.7.2 already includes.

Set BAZEL_DEV_VERSION_OVERRIDE to work around
https://github.com/bazelbuild/bazel/issues/27401, where the stage 1
bootstrap otherwise reports an empty bazel_version to bazel_features.

The x86_64-linux, aarch64-linux and aarch64-darwin bazelDeps hashes
were each reproduced on two independent builds. The x86_64-darwin hash
is carried over from 7.7.0 and has not been rebuilt.

Co-authored-by: Dmitry Ivankov <boltzmannrain@gmail.com>
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ba/bazel_7/package.nix         | 30 +++++++++------------
 pkgs/by-name/ba/bazel_7/xcode_locator.patch | 10 +++----
 2 files changed, 18 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/ba/bazel_7/package.nix b/pkgs/by-name/ba/bazel_7/package.nix
index 0f6a51a2dd92..fca59cebdd25 100644
--- a/pkgs/by-name/ba/bazel_7/package.nix
+++ b/pkgs/by-name/ba/bazel_7/package.nix
@@ -6,7 +6,6 @@
   makeWrapper,
   writeTextFile,
   replaceVars,
-  fetchpatch,
   writeShellApplication,
   makeBinaryWrapper,
   buildFHSEnv,
@@ -45,7 +44,7 @@
   # Always assume all markers valid (this is needed because we remove markers; they are non-deterministic).
   # Also, don't clean up environment variables (so that NIX_ environment variables are passed to compilers).
   enableNixHacks ? false,
-  version ? "7.6.0",
+  version ? "7.7.2",
 }:
 
 let
@@ -53,7 +52,7 @@ let
 
   src = fetchurl {
     url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-dist.zip";
-    hash = "sha256-eQKNB38G8ziDuorzoj5Rne/DZQL22meVLrdK0z7B2FI=";
+    hash = "sha256-9AyItS2iknRrbM90Kg4/CJen5Kwk0BQ7hg8YV/Ig1ew=";
   };
 
   defaultShellUtils =
@@ -109,23 +108,23 @@ let
       if stdenv.hostPlatform.system == "x86_64-linux" then
         fetchurl {
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-x86_64";
-          hash = "sha256-94KFvsS7fInXFTQZPzMq6DxnHQrRktljwACyAz8adSw=";
+          hash = "sha256-xu60y1/pZ52W3FtUEmtghYlWVnVQp9l52uZd8V9NRoE=";
         }
       else if stdenv.hostPlatform.system == "aarch64-linux" then
         fetchurl {
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-arm64";
-          hash = "sha256-wfuZLSHa77wr0A4ZLF5DqH7qyOljYNXM2a5imoS+nGQ";
+          hash = "sha256-BFpk81MhBxveWJp5oFXBLoDmJxf+U7AwbcaiJYUekKY=";
         }
       else if stdenv.hostPlatform.system == "x86_64-darwin" then
         fetchurl {
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-darwin-x86_64";
-          hash = "sha256-qAb9s6R5+EbqVfWHUT7sk1sOrbDEPv4EhgXH7nC46Zw=";
+          hash = "sha256-TB81O3Ya6ZtoiAdUZB/0ETsDQxx5vI+u1r1sM2/L2j8=";
         }
       else
         fetchurl {
           # stdenv.hostPlatform.system == "aarch64-darwin"
           url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel-${version}-darwin-arm64";
-          hash = "sha256-4bRp4OvkRIvhpZ2r/eFJdwrByECHy3rncDEM1tClFYo=";
+          hash = "sha256-f1DqJw3On5MVr7Klg3Hdhm57I6FPBTPeRwuyNa/yhW8=";
         };
 
     nativeBuildInputs = [ makeWrapper ];
@@ -260,14 +259,14 @@ let
       outputHashMode = "recursive";
       outputHash =
         if stdenv.hostPlatform.system == "x86_64-linux" then
-          "sha256-yKy6IBIkjvN413kFMgkWCH3jAgF5AdpxrVnQyhgfWPA="
+          "sha256-/1Q437I+Yx/qdTyTFk++GXY0MGE+7nJ0rZkZlMGNo0k="
         else if stdenv.hostPlatform.system == "aarch64-linux" then
-          "sha256-NW/JMVC7k2jBW+d8syMl9L5tDB7SQENJtlMFjAKascI="
+          "sha256-UuQ3GEMby3marlHLxBbvXxU6H2rOyxMCv7OaKwQvz5A="
         else if stdenv.hostPlatform.system == "aarch64-darwin" then
-          "sha256-QVk0Qr86U350oLJ5P50SE6CUYqn5XEqgGCXVf+89wVY="
+          "sha256-MOPAszRIP05ruAdghxciNdIqyMA5E5Huc9QNwRNpMJU="
         else
           # x86_64-darwin
-          "sha256-VDrqS9YByYxboF6AcjAR0BRZa5ioGgX1pjx09zPfWTE=";
+          "sha256-sF/uPsKOeeEiCpoPfLjCXYoVEscTbZRepUdnWabFt8w=";
       outputHashAlgo = "sha256";
 
     };
@@ -403,12 +402,6 @@ stdenv.mkDerivation rec {
     (replaceVars ./bazel_rc.patch {
       bazelSystemBazelRCPath = bazelRC;
     })
-
-    # Fix build with gcc 15 by adding missing headers
-    (fetchpatch {
-      url = "https://github.com/bazelbuild/bazel/commit/1d206cac050b6c7d9ce65403e6a9909a49bfe4bc.patch";
-      hash = "sha256-Tg5o1Va7dd5hvXbWhZiog+VtuiqngqbbYOkCafVudDs=";
-    })
   ]
   # See enableNixHacks argument above.
   ++ lib.optional enableNixHacks ./nix-build-bazel-package-hacks.patch;
@@ -615,6 +608,9 @@ stdenv.mkDerivation rec {
     # Note that .bazelversion is always correct and is based on bazel-*
     # executable name, version checks should work fine
     export EMBED_LABEL="${version}- (@non-git)"
+    # need extra env var to workaround
+    # https://github.com/bazelbuild/bazel/issues/27401
+    export BAZEL_DEV_VERSION_OVERRIDE="${version}- (@non-git)"
 
     echo "Stage 1 - Running bazel bootstrap script"
     ${bash}/bin/bash ./bazel_src/compile.sh
diff --git a/pkgs/by-name/ba/bazel_7/xcode_locator.patch b/pkgs/by-name/ba/bazel_7/xcode_locator.patch
index c954de9d9e2a..d9fe4cf8fe72 100644
--- a/pkgs/by-name/ba/bazel_7/xcode_locator.patch
+++ b/pkgs/by-name/ba/bazel_7/xcode_locator.patch
@@ -1,13 +1,13 @@
+diff --git a/tools/osx/BUILD b/tools/osx/BUILD
+index 5b99589ad4..e22708f1bb 100644
 --- a/tools/osx/BUILD
 +++ b/tools/osx/BUILD
-@@ -28,8 +28,8 @@ exports_files([
+@@ -28,7 +28,7 @@ exports_files([
  
  DARWIN_XCODE_LOCATOR_COMPILE_COMMAND = """
    /usr/bin/xcrun --sdk macosx clang -mmacosx-version-min=10.13 -fobjc-arc -framework CoreServices \
--      -framework Foundation -arch arm64 -arch x86_64 -Wl,-no_adhoc_codesign -Wl,-no_uuid -o $@ $< && \
-+      -framework Foundation                          -Wl,-no_adhoc_codesign -Wl,-no_uuid -o $@ $< && \
--  env -i codesign --identifier $@ --force --sign - $@
-+  /usr/bin/env -i /usr/bin/codesign --identifier $@ --force --sign - $@
+-      -framework Foundation -arch arm64 -arch x86_64 -o $@ $<
++      -framework Foundation                          -o $@ $<
  """
  
  genrule(
