From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chickenPackages.chickenEggs.glut: fix eval on darwin
Date: Thu, 04 Sep 2025 16:40:42 +0000
Message-ID: <440201.patch.60182f56698c@nixpkgs.nixlore.dev>
In-Reply-To: <440201@nixpkgs.nixlore.dev>
References: <440201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440201/commits/60182f56698cd728628406393f6aed0460a52ec5
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/overrides.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index bc4ecfb4e8fe..5957f10a746b 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -90,11 +90,13 @@ in
   glut =
     old:
     (brokenOnDarwin old)
-    // (addToCscOptions [
-      "-I${(lib.getDev pkgs.libglut)}/include"
-      "-I${(lib.getDev pkgs.libGL)}/include"
-      "-I${(lib.getDev pkgs.libGLU)}/include"
-    ] old)
+    // lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) (
+      addToCscOptions [
+        "-I${(lib.getDev pkgs.libglut)}/include"
+        "-I${(lib.getDev pkgs.libGL)}/include"
+        "-I${(lib.getDev pkgs.libGLU)}/include"
+      ] old
+    )
     // (addToBuildInputs pkgs.libglut old);
   iconv = addToBuildInputs (lib.optional stdenv.hostPlatform.isDarwin pkgs.libiconv);
   icu = addToBuildInputsWithPkgConfig pkgs.icu;
