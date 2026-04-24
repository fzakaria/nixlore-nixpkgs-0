From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spidermonkey_{115,128,140}: provide sdkroot directly
Date: Fri, 24 Apr 2026 16:13:49 +0000
Message-ID: <513115.patch.ff37bd99e798@nixpkgs.nixlore.dev>
In-Reply-To: <513115@nixpkgs.nixlore.dev>
References: <513115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513115/commits/ff37bd99e79834cca226aabdbf8c055cc9390bb0
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need xcbuild for discovery.
---
 .../development/interpreters/spidermonkey/common.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index a8d37f457f3d..dd4bfcb45b7d 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -21,7 +21,6 @@
   rustc,
   which,
   zip,
-  xcbuild,
 
   # runtime
   icu75,
@@ -32,6 +31,9 @@
   libiconv,
 }:
 
+let
+  apple-sdk = (if (lib.versionAtLeast version "140") then apple-sdk_15 else apple-sdk_14);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "spidermonkey";
   inherit version;
@@ -87,9 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (lib.versionAtLeast version "128") [
     rust-cbindgen
     rustPlatform.bindgenHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    xcbuild
   ];
 
   buildInputs = [
@@ -100,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libiconv
-    (if (lib.versionAtLeast version "140") then apple-sdk_15 else apple-sdk_14)
+    apple-sdk
   ];
 
   depsBuildBuild = [
@@ -129,6 +128,9 @@ stdenv.mkDerivation (finalAttrs: {
     # https://bugzilla.mozilla.org/show_bug.cgi?id=1957023
     "--includedir=${placeholder "dev"}/include"
   ]
+  ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+    "--with-macos-sdk=${apple-sdk.sdkroot}"
+  ]
   ++ [
     "--disable-jemalloc"
     "--disable-strip"
