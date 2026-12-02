From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wget2: 2.2.1 -> 2.3.0
Date: Wed, 02 Dec 2026 15:48:46 +0000
Message-ID: <596680.patch.8c3bc20af46a@nixpkgs.nixlore.dev>
In-Reply-To: <596680@nixpkgs.nixlore.dev>
References: <596680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596680/commits/8c3bc20af46a0bf48c2324f3196311b91c56264c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wg/wget2/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wg/wget2/package.nix b/pkgs/by-name/wg/wget2/package.nix
index 2b6fe4db9b08..ef6464b91903 100644
--- a/pkgs/by-name/wg/wget2/package.nix
+++ b/pkgs/by-name/wg/wget2/package.nix
@@ -5,7 +5,8 @@
   # build support
   autoreconfHook,
   flex,
-  gnulib,
+  gnulib_20260920,
+  gperf,
   pkg-config,
   texinfo,
   # libraries
@@ -28,7 +29,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wget2";
-  version = "2.2.1";
+  version = "2.3.0";
 
   outputs = [
     "out"
@@ -40,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "gnuwget";
     repo = "wget2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-od5Zyeod3auMY3u0IxMEMHnGeKGzEgMk+W5jjMQqSXc=";
+    hash = "sha256-6IBt0JYpJ1LWhSjwfqbN6qFQzmi2PEDoZH30L5N+LbY=";
   };
 
   # wget2_noinstall contains forbidden reference to /build/
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoreconfHook
     flex
+    gperf
     lzip
     pkg-config
     texinfo
@@ -81,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     # copy gnulib into build dir and make writable.
     # Otherwise ./bootstrap copies the non-writable files from nix store and fails to modify them
     rmdir gnulib
-    cp -r ${gnulib} gnulib
+    cp -r ${gnulib_20260920} gnulib
     chmod -R u+w gnulib/{build-aux,lib}
 
     ./bootstrap --no-git --gnulib-srcdir=gnulib --skip-po
