From: "wucke13" <wucke13+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wasilibc: refactor and clean up the package
Date: Wed, 30 Jul 2025 12:56:54 +0000
Message-ID: <429596.patch.d8603c74deac@nixpkgs.nixlore.dev>
In-Reply-To: <429596@nixpkgs.nixlore.dev>
References: <429596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429596/commits/d8603c74deac7e0a7a9b4d202dd30ae91a136810
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove unused import
- remove unnecessary `let .. in` binding
  - it is unclear to me what the benefit of this binding was, likely a
    remnant from more elaborate src fetching in the past
- replace `buildPackages.fetchFromGitHub` by just `fetchFromGitHub`
  - it is unclear to me why manual splicing would be needed here
- remove old fix from previous version
  - The bugreport was initially for version 16, the last activity in it
    mentions version 20 of the sdk, we are now at version 27
- add myself as maintainer

Co-authored-by: applePrincess <appleprincess@appleprincess.io>
Signed-off-by: wucke13 <wucke13+github@gmail.com>
---
 pkgs/by-name/wa/wasilibc/package.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/wa/wasilibc/package.nix b/pkgs/by-name/wa/wasilibc/package.nix
index 54dbd7d0a139..91747c477733 100644
--- a/pkgs/by-name/wa/wasilibc/package.nix
+++ b/pkgs/by-name/wa/wasilibc/package.nix
@@ -1,22 +1,19 @@
 {
   stdenvNoLibc,
-  buildPackages,
+  fetchFromGitHub,
   lib,
   firefox-unwrapped,
   firefox-esr-unwrapped,
 }:
 
-let
+stdenvNoLibc.mkDerivation (finalAttrs: {
   pname = "wasilibc";
-  version = "27-unstable-2025-07-27";
-in
-stdenvNoLibc.mkDerivation {
-  inherit pname version;
+  version = "27";
 
-  src = buildPackages.fetchFromGitHub {
+  src = fetchFromGitHub {
     owner = "WebAssembly";
     repo = "wasi-libc";
-    rev = "3f7eb4c7d6ede4dde3c4bffa6ed14e8d656fe93f";
+    tag = "wasi-sdk-${finalAttrs.version}";
     hash = "sha256-RIjph1XdYc1aGywKks5JApcLajbNFEuWm+Wy/GMHddg=";
     fetchSubmodules = true;
   };
@@ -43,10 +40,7 @@ stdenvNoLibc.mkDerivation {
       "SYSROOT_LIB:=$SYSROOT_LIB"
       "SYSROOT_INC:=$SYSROOT_INC"
       "SYSROOT_SHARE:=$SYSROOT_SHARE"
-      # https://bugzilla.mozilla.org/show_bug.cgi?id=1773200
-      "BULK_MEMORY_SOURCES:="
     )
-
   '';
 
   enableParallelBuilding = true;
@@ -63,13 +57,14 @@ stdenvNoLibc.mkDerivation {
   };
 
   meta = with lib; {
-    changelog = "https://github.com/WebAssembly/wasi-sdk/releases/tag/wasi-sdk-${version}";
+    changelog = "https://github.com/WebAssembly/wasi-sdk/releases/tag/wasi-sdk-${finalAttrs.version}";
     description = "WASI libc implementation for WebAssembly";
     homepage = "https://wasi.dev";
     platforms = platforms.wasi;
     maintainers = with maintainers; [
       matthewbauer
       rvolosatovs
+      wucke13
     ];
     license = with licenses; [
       asl20
@@ -77,4 +72,4 @@ stdenvNoLibc.mkDerivation {
       mit
     ];
   };
-}
+})
