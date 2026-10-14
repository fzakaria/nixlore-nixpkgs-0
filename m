From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] findent: add riscv64-linux support
Date: Wed, 14 Oct 2026 05:35:15 +0000
Message-ID: <573897.patch.283f75434e6c@nixpkgs.nixlore.dev>
In-Reply-To: <573897@nixpkgs.nixlore.dev>
References: <573897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573897/commits/283f75434e6c3a1ac9447b14765126b00c4fd48f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/findent/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/findent/package.nix b/pkgs/by-name/fi/findent/package.nix
index b78ee6bf4029..b5f64b2d1f41 100644
--- a/pkgs/by-name/fi/findent/package.nix
+++ b/pkgs/by-name/fi/findent/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  buildPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,6 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-4tqLjAwZYbK8nc5MbKp5ytCSRdNjiL6h/ALE7B/YuZg=";
   };
 
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   enableParallelBuilding = true;
 
   doCheck = true;
@@ -25,6 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     mainProgram = "findent";
     maintainers = with lib.maintainers; [ sheepforce ];
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
   };
 })
