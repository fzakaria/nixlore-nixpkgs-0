From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] autogen: enable pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 11:04:38 +0000
Message-ID: <593566.patch.c0a3945a5f2e@nixpkgs.nixlore.dev>
In-Reply-To: <593566@nixpkgs.nixlore.dev>
References: <593566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593566/commits/c0a3945a5f2ebd2f6b116eb962ce0aef4afa51a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autogen/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/au/autogen/package.nix b/pkgs/by-name/au/autogen/package.nix
index 12e26743e826..d483d4f897d7 100644
--- a/pkgs/by-name/au/autogen/package.nix
+++ b/pkgs/by-name/au/autogen/package.nix
@@ -10,6 +10,7 @@
   perl,
   guile,
   libxml2,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -152,6 +153,8 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -163,5 +166,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/autogen/";
     platforms = lib.platforms.all;
     maintainers = [ ];
+    pkgConfigModules = [ "autoopts" ];
   };
 })
