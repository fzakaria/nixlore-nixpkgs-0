From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdv: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 18:57:20 +0000
Message-ID: <595720.patch.8f7bf1839b4b@nixpkgs.nixlore.dev>
In-Reply-To: <595720@nixpkgs.nixlore.dev>
References: <595720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595720/commits/8f7bf1839b4ba1c6c49348e01bea93583173f083
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libdv/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdv/package.nix b/pkgs/by-name/li/libdv/package.nix
index 1bf20a19a0dd..355fd0db5228 100644
--- a/pkgs/by-name/li/libdv/package.nix
+++ b/pkgs/by-name/li/libdv/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   popt,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -11,13 +12,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://sourceforge/libdv/libdv-${finalAttrs.version}.tar.gz";
-    sha256 = "1fl96f2xh2slkv1i1ix7kqk576a0ak1d33cylm0mbhm96d0761d3";
+    hash = "sha256-owVzQDOpwlVBpZ6N0cJUQJlTJp6nxxDDnlQL2IUzibo=";
   };
 
   # Disable priority scheduling on Darwin because it doesn’t support sched_setscheduler.
   postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace encodedv/dvconnect.c \
-      --replace '#ifdef _SC_PRIORITY_SCHEDULING' '#if 0'
+      --replace-fail '#ifdef _SC_PRIORITY_SCHEDULING' '#if 0'
   '';
 
   configureFlags = [
@@ -30,10 +31,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ popt ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Software decoder for DV format video, as defined by the IEC 61834 and SMPTE 314M standards";
     homepage = "https://sourceforge.net/projects/libdv/";
     license = lib.licenses.lgpl21Plus;
+    pkgConfigModules = [ "libdv" ];
     platforms = lib.platforms.unix;
   };
 })
