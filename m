From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ubpm: modernise
Date: Tue, 11 Nov 2025 03:25:47 +0000
Message-ID: <460553.patch.7aeb76789b08@nixpkgs.nixlore.dev>
In-Reply-To: <460553@nixpkgs.nixlore.dev>
References: <460553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460553/commits/7aeb76789b084ca97f6b9610d6e533ad0aa32418
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ub/ubpm/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ub/ubpm/package.nix b/pkgs/by-name/ub/ubpm/package.nix
index 258189f57174..f4a79554fb9d 100644
--- a/pkgs/by-name/ub/ubpm/package.nix
+++ b/pkgs/by-name/ub/ubpm/package.nix
@@ -20,9 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
-  preConfigure = ''
-    cd ./sources/
-  '';
+  sourceRoot = "${finalAttrs.src.name}/sources";
 
   postFixup = ''
     wrapQtApp $out/bin/ubpm
@@ -48,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://codeberg.org/LazyT/ubpm";
+    changelog = "https://codeberg.org/LazyT/ubpm/releases/tag/${finalAttrs.version}";
     description = "Universal Blood Pressure Manager";
     mainProgram = "ubpm";
     license = lib.licenses.gpl3Only;
