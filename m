From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] chickenPackages.chickenEggs.glut: mark broken on darwin
Date: Sun, 31 Aug 2025 21:01:03 +0000
Message-ID: <439007.patch.40306c043901@nixpkgs.nixlore.dev>
In-Reply-To: <439007@nixpkgs.nixlore.dev>
References: <439007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439007/commits/40306c043901258dfef224b9a7db4dd4edf8dc35
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index 6ae9ad478281..faad93985682 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -89,7 +89,8 @@ in
   glls = addPkgConfig;
   glut =
     old:
-    (addToCscOptions [
+    (brokenOnDarwin old)
+    // (addToCscOptions [
       "-I${(lib.getDev pkgs.libglut)}/include"
       "-I${(lib.getDev pkgs.libGL)}/include"
       "-I${(lib.getDev pkgs.libGLU)}/include"
