From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/87] level-zero: add its own lib dir to RUNPATH
Date: Tue, 01 Dec 2026 15:28:11 +0000
Message-ID: <596149.patch.4b284da34c7c@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/4b284da34c7c002a3b40c813c55a88ad69a58a4e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/level-zero/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index d186eaf45030..c5b33e9491d2 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     addDriverRunpath $out/lib/libze_loader.so
+    patchelf --add-rpath $out/lib $out/lib/libze_loader.so
   '';
 
   setupHook = ./setup-hook.sh;
