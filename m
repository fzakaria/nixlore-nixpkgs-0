From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libfido2: add pkgConfigModules/testMetaPkgConfig
Date: Fri, 04 Dec 2026 14:30:09 +0000
Message-ID: <597514.patch.b23891cd3424@nixpkgs.nixlore.dev>
In-Reply-To: <597514@nixpkgs.nixlore.dev>
References: <597514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597514/commits/b23891cd34246ec21c3982af6f7fb7eef1283689
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libfido2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libfido2/package.nix b/pkgs/by-name/li/libfido2/package.nix
index 08ffa116e68e..e0197131538b 100644
--- a/pkgs/by-name/li/libfido2/package.nix
+++ b/pkgs/by-name/li/libfido2/package.nix
@@ -13,6 +13,7 @@
   zlib,
   withPcsclite ? true,
   pcsclite,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -73,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
   # causes possible redefinition of _FORTIFY_SOURCE?
   hardeningDisable = [ "fortify3" ];
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -83,5 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ prusnak ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "libfido2" ];
   };
 })
