From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chickenPackages.chickenEggs.glut: mark broken on darwin
Date: Wed, 13 Aug 2025 19:10:13 +0000
Message-ID: <433457.patch.819f42663ee3@nixpkgs.nixlore.dev>
In-Reply-To: <433457@nixpkgs.nixlore.dev>
References: <433457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433457/commits/819f42663ee3d037c5ca2b29b946fe164fd66567
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 2e8f714a5dc1..0e392e05da0a 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -116,7 +116,8 @@ in
   glls = addPkgConfig;
   glut =
     old:
-    (addToCscOptions [
+    (brokenOnDarwin old)
+    // (addToCscOptions [
       "-I${(lib.getDev pkgs.libglut)}/include"
       "-I${(lib.getDev pkgs.libGL)}/include"
       "-I${(lib.getDev pkgs.libGLU)}/include"
