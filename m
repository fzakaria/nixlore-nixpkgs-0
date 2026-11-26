From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libxaw3d: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 20:25:47 +0000
Message-ID: <593821.patch.a2191cc255f7@nixpkgs.nixlore.dev>
In-Reply-To: <593821@nixpkgs.nixlore.dev>
References: <593821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593821/commits/a2191cc255f75424671fe5ee7711ff5b6e96ee74
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxaw3d/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libxaw3d/package.nix b/pkgs/by-name/li/libxaw3d/package.nix
index 702bac13ab98..0db851470d38 100644
--- a/pkgs/by-name/li/libxaw3d/package.nix
+++ b/pkgs/by-name/li/libxaw3d/package.nix
@@ -14,6 +14,7 @@
   libxt,
   xorgproto,
   nix-update-script,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -52,6 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = nix-update-script { extraArgs = [ "--version-regex=libXaw3d-(.*)" ]; };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -62,5 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [ "xaw3d" ];
   };
 })
