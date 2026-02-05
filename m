From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] almonds: update to use python3Packages for building and dependencies
Date: Thu, 05 Feb 2026 16:25:18 +0000
Message-ID: <487327.patch.4da6e0756a5a@nixpkgs.nixlore.dev>
In-Reply-To: <487327@nixpkgs.nixlore.dev>
References: <487327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487327/commits/4da6e0756a5a84fad101abd18f734b8425486a43
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/almonds/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/al/almonds/package.nix b/pkgs/by-name/al/almonds/package.nix
index 87b3b2c3fead..38d40a1657ac 100644
--- a/pkgs/by-name/al/almonds/package.nix
+++ b/pkgs/by-name/al/almonds/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   ncurses,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "almonds";
   version = "1.25b";
   pyproject = true;
@@ -17,13 +17,13 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     sha256 = "0j8d8jizivnfx8lpc4w6sbqj5hq35nfz0vdg7ld80sc5cs7jr3ws";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  build-system = with python3Packages; [ setuptools ];
 
-  dependencies = with python3.pkgs; [ pillow ];
+  dependencies = with python3Packages; [ pillow ];
 
   buildInputs = [ ncurses ];
 
-  nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
   meta = {
     description = "Terminal Mandelbrot fractal viewer";
