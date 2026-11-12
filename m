From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] double-conversion: enable strictDeps, enable structuredAttrs
Date: Thu, 12 Nov 2026 18:08:02 +0000
Message-ID: <587293.patch.900722fc1149@nixpkgs.nixlore.dev>
In-Reply-To: <587293@nixpkgs.nixlore.dev>
References: <587293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587293/commits/900722fc114992a47a036557d34514a0c99df2f6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/double-conversion/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/do/double-conversion/package.nix b/pkgs/by-name/do/double-conversion/package.nix
index 25df8ddcb8fa..7a9e6991df65 100644
--- a/pkgs/by-name/do/double-conversion/package.nix
+++ b/pkgs/by-name/do/double-conversion/package.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     ctestCheckHook
   ];
 
+  strictDeps = true;
+
   doCheck = true;
 
   cmakeFlags = [
@@ -46,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     pkgConfigModules = [ "double-conversion" ];
     changelog = "https://github.com/google/double-conversion/blob/${finalAttrs.src.tag}/Changelog";
