From: "highghlow" <highghlow@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtirpc: now using fetchgit
Date: Thu, 12 Nov 2026 14:30:02 +0000
Message-ID: <587216.patch.e5c23dca94e6@nixpkgs.nixlore.dev>
In-Reply-To: <587216@nixpkgs.nixlore.dev>
References: <587216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587216/commits/e5c23dca94e6e212b1c54576c303ed73aaa74dc1
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtirpc/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
index 560039ab7229..96cda1817ff4 100644
--- a/pkgs/by-name/li/libtirpc/package.nix
+++ b/pkgs/by-name/li/libtirpc/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchurl,
+  fetchgit,
   lib,
   stdenv,
   autoreconfHook,
@@ -10,12 +10,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libtirpc";
   version = "1.3.7";
 
-  src = fetchurl {
-    url = "https://git.linux-nfs.org/?p=steved/libtirpc.git;a=snapshot;h=refs/tags/libtirpc-${
-      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
-    };sf=tgz";
-    hash = "sha256-VGftEr3xzCp8O3oqCjIZozlq599gxN5IsHBRaG37GP4=";
-    name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+  src = fetchgit {
+    url = "https://git.linux-nfs.org/cgit/steved/libtirpc.git";
+    tag = "libtirpc-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    hash = "sha256-ZO3TTDK2Nlz7ZiAErLCaUzt8eGXkI12r07u7YJvSCtA=";
   };
 
   outputs = [
