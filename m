From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] firefox-unwrapped: 161.0.1 -> 162.0
Date: Tue, 08 Dec 2026 23:26:15 +0000
Message-ID: <599632.patch.36475163ddf7@nixpkgs.nixlore.dev>
In-Reply-To: <599632@nixpkgs.nixlore.dev>
References: <599632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599632/commits/36475163ddf733e0d81629c43407dd7cd9504744
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.firefox.com/en-US/firefox/162.0/releasenotes/

(cherry picked from commit 0afcbd98449685139d5b7f9a8fc9eabcdd9a7cf5)
---
 .../browsers/firefox/packages/firefox.nix     |  4 +--
 .../build-mozilla-mach/default.nix            | 36 ++++++++++++-------
 2 files changed, 26 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
index 6555261a00bb..3f5f5111dc72 100644
--- a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
@@ -9,10 +9,10 @@
 
 buildMozillaMach rec {
   pname = "firefox";
-  version = "161.0.1";
+  version = "162.0";
   src = fetchurl {
     url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
-    sha512 = "c0bef1c2784d2b735dd699146410db0a236a0ce8d7ae3da67bbed23b513454fd08c4354ce9c679101416461b3fc387fc5da3f2d7f9b7a485995025c391e508e7";
+    sha512 = "e4bc89859a07531fedfd84ce627656fc37fd3ad919d4344fd6770afcfb0303e9533a6ae986f4b8b8bc6954a0ce7a326a8638bee6fb2f8e026559ac967cea4e1d";
   };
 
   meta = {
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 47d017620a88..4a65592a600c 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -91,6 +91,7 @@ in
   nspr,
   nss_esr,
   nss_latest,
+  nss_3_133,
   onnxruntime,
   pango,
   libxt,
@@ -109,9 +110,7 @@ in
   pkgsBuildBuild,
 
   # Darwin
-  apple-sdk_14,
-  apple-sdk_15,
-  apple-sdk_26,
+  apple-sdk_27,
   cups,
   rsync, # used when preparing .app directory
 
@@ -340,6 +339,19 @@ buildStdenv.mkDerivation {
     lib.optionals (lib.versionAtLeast version "136") [ ./136-no-buildconfig.patch ]
     # Add MOZ_SYSTEM_DIR env var for native messaging host support
     ++ lib.optionals (lib.versionAtLeast version "133") [ ./133-env-var-for-system-dir.patch ]
+    ++
+      lib.optionals (lib.versionAtLeast version "162" && lib.versionOlder apple-sdk_27.version "27.2")
+        [
+          (fetchpatch {
+            url = "https://github.com/mozilla-firefox/firefox/commit/4452f4cd3bc0bcd88449b6e8a0614a0f767ec787.patch";
+            hash = "sha256-vFDji0ynMEeVIVl6ayfP2n+zoVJzGjfd8tjPMOJne4k=";
+            revert = true;
+            includes = [
+              "build/moz.configure/toolchain.configure"
+              "python/mozbuild/mozbuild/test/configure/macos_fake_sdk/SDKSettings.plist"
+            ];
+          })
+        ]
     ++ extraPatches;
 
   postPatch = ''
@@ -545,14 +557,7 @@ buildStdenv.mkDerivation {
     zip
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (
-      if lib.versionAtLeast version "145" then
-        apple-sdk_26
-      else if lib.versionAtLeast version "138" then
-        apple-sdk_15
-      else
-        apple-sdk_14
-    )
+    apple-sdk_27
     cups
   ]
   ++ (lib.optionals (!stdenv.hostPlatform.isDarwin) (
@@ -583,7 +588,14 @@ buildStdenv.mkDerivation {
       pixman
       xorgproto
       zlib
-      (if (lib.versionAtLeast version "154") then nss_latest else nss_esr)
+      (
+        if (lib.versionAtLeast version "162") then
+          nss_latest
+        else if (lib.versionAtLeast version "154") then
+          nss_3_133
+        else
+          nss_esr
+      )
     ]
     ++ lib.optional withALSA alsa-lib
     ++ lib.optional withJACK libjack2
