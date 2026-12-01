From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeflate: add cmakeConfigModules/hasCmakeConfigModules
Date: Tue, 01 Dec 2026 12:01:08 +0000
Message-ID: <596077.patch.8ee0770032d0@nixpkgs.nixlore.dev>
In-Reply-To: <596077@nixpkgs.nixlore.dev>
References: <596077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596077/commits/8ee0770032d0c57a0332077d416a846ed9a0ebb3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdeflate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/li/libdeflate/package.nix b/pkgs/by-name/li/libdeflate/package.nix
index 210e24ca6ae4..c78ad780ce96 100644
--- a/pkgs/by-name/li/libdeflate/package.nix
+++ b/pkgs/by-name/li/libdeflate/package.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
     };
+    cmake-config = testers.hasCmakeConfigModules {
+      package = finalAttrs.finalPackage;
+    };
   };
 
   doCheck = true;
@@ -51,5 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
       kaction
     ];
     pkgConfigModules = [ "libdeflate" ];
+    cmakeConfigModules = [ "libdeflate" ];
   };
 })
