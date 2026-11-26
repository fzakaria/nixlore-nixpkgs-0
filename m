From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gss: fix version, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 09:51:08 +0000
Message-ID: <593524.patch.60edac47bba4@nixpkgs.nixlore.dev>
In-Reply-To: <593524@nixpkgs.nixlore.dev>
References: <593524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593524/commits/60edac47bba41d2429570f8f7e0f72cd42019e17
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gs/gss/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gs/gss/package.nix b/pkgs/by-name/gs/gss/package.nix
index 9f15e9a22ab7..099f1655e473 100644
--- a/pkgs/by-name/gs/gss/package.nix
+++ b/pkgs/by-name/gs/gss/package.nix
@@ -14,6 +14,7 @@
   texinfo,
   withShishi ? !stdenv.hostPlatform.isDarwin,
   shishi,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,6 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
   # Reported to bug-gss@gnu.org with Message-ID: <87cyngavtt.fsf@alyssa.is>.
   postPatch = ''
     rm tests/krb5context.c
+    # We don't use the dist tarball (see above), so we need to set the version ourselves
+    echo ${finalAttrs.version} > .tarball-version
   '';
 
   nativeBuildInputs = [
@@ -76,6 +79,8 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i 's,\(-lshishi\),-L${shishi}/lib \1,' $out/lib/libgss.la
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -85,5 +90,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "gss" ];
   };
 })
