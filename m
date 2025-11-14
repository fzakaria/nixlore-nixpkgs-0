From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] manim-slides: pin av at 13.1.0
Date: Fri, 14 Nov 2025 15:04:21 +0000
Message-ID: <461602.patch.813140d8fd56@nixpkgs.nixlore.dev>
In-Reply-To: <461602@nixpkgs.nixlore.dev>
References: <461602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461602/commits/813140d8fd561428499279b7ad95f258b173d1dc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manim-slides/package.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix          |  6 ------
 2 files changed, 14 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/ma/manim-slides/package.nix

diff --git a/pkgs/by-name/ma/manim-slides/package.nix b/pkgs/by-name/ma/manim-slides/package.nix
new file mode 100644
index 000000000000..ec66070ce3e4
--- /dev/null
+++ b/pkgs/by-name/ma/manim-slides/package.nix
@@ -0,0 +1,14 @@
+{
+  python3Packages,
+}:
+
+let
+  pythonPackages = python3Packages.overrideScope (
+    self: super: {
+      av = self.av_13;
+    }
+  );
+in
+(pythonPackages.toPythonApplication pythonPackages.manim-slides).overridePythonAttrs (oldAttrs: {
+  dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.pyqt6-full;
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1bc4374bf88..c0cca4ddc872 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11143,12 +11143,6 @@ with pkgs;
 
   m32edit = callPackage ../applications/audio/midas/m32edit.nix { };
 
-  manim-slides =
-    (python3Packages.toPythonApplication python3Packages.manim-slides).overridePythonAttrs
-      (oldAttrs: {
-        dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.pyqt6-full;
-      });
-
   manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
 
   minari = python3Packages.toPythonApplication python3Packages.minari;
