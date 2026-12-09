From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] firefox-unwrapped: 161.0.1 -> 162.0
Date: Wed, 09 Dec 2026 09:48:12 +0000
Message-ID: <599772.patch.e4d718920edf@nixpkgs.nixlore.dev>
In-Reply-To: <599772@nixpkgs.nixlore.dev>
References: <599772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599772/commits/e4d718920edfc5ceaa76e8a5709571b2942418ef
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209094812.GsQ24oo3s1wD4COTIJNMg7QWmoNcIW8OTz1Uccxvam4@z>

https://www.firefox.com/en-US/firefox/162.0/releasenotes/

(cherry picked from commit 0afcbd98449685139d5b7f9a8fc9eabcdd9a7cf5)
---
 .../browsers/firefox/packages/firefox.nix     |  4 +-
 .../build-mozilla-mach/default.nix            | 45 ++++++++++++++-----
 2 files changed, 35 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages/firefox.nix b/pkgs/applications/networking/browsers/firefox/packages/firefox.nix
index 609735eeb6ad..3408a0f179ab 100644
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
index 607a0de68217..f8ae63a18dc1 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -95,6 +95,7 @@ in
   nss_esr,
   nss_esr_3_125,
   nss_latest,
+  nss_3_133,
   onnxruntime,
   pango,
   libxt,
@@ -113,8 +114,6 @@ in
   pkgsBuildBuild,
 
   # Darwin
-  apple-sdk_14,
-  apple-sdk_15,
   apple-sdk_26,
   cups,
   rsync, # used when preparing .app directory
@@ -363,7 +362,12 @@ buildStdenv.mkDerivation {
       ./153-cbindgen-0.29.4-compat.patch
     ]
     ++
-      lib.optionals (lib.versionAtLeast version "153" && lib.versionOlder apple-sdk_26.version "26.5")
+      lib.optionals
+        (
+          lib.versionAtLeast version "153"
+          && lib.versionOlder version "162"
+          && lib.versionOlder apple-sdk_26.version "26.5"
+        )
         [
           (fetchpatch {
             url = "https://github.com/mozilla-firefox/firefox/commit/aeec1ac9fb000105dac8eb7b20de817c5fc231b9.patch";
@@ -375,6 +379,28 @@ buildStdenv.mkDerivation {
             ];
           })
         ]
+    ++
+      lib.optionals (lib.versionAtLeast version "162" && lib.versionOlder apple-sdk_26.version "27.2")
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
+          (fetchpatch {
+            url = "https://github.com/mozilla-firefox/firefox/commit/bf2ce77127d8d2715fa26b5d8199f637c7b2c73d.patch";
+            hash = "sha256-gF4zten+A1kgt2EMXQx77Q6vO+s26ZijgkNAJEZ+aUw=";
+            revert = true;
+            includes = [
+              "build/moz.configure/toolchain.configure"
+              "python/mozbuild/mozbuild/test/configure/macos_fake_sdk/SDKSettings.plist"
+            ];
+          })
+        ]
     ++ extraPatches;
 
   postPatch = ''
@@ -578,14 +604,7 @@ buildStdenv.mkDerivation {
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
+    apple-sdk_26
     cups
   ]
   ++ (lib.optionals (!stdenv.hostPlatform.isDarwin) (
@@ -617,8 +636,10 @@ buildStdenv.mkDerivation {
       xorgproto
       zlib
       (
-        if (lib.versionAtLeast version "154") then
+        if (lib.versionAtLeast version "162") then
           nss_latest
+        else if (lib.versionAtLeast version "154") then
+          nss_3_133
         else if (lib.versionAtLeast version "144") then
           nss_esr_3_125
         else
