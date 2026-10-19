From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopenjtalk-plus: fix build with Cython 3.3.0
Date: Mon, 19 Oct 2026 18:26:54 +0000
Message-ID: <576063.patch.dfb035a64942@nixpkgs.nixlore.dev>
In-Reply-To: <576063@nixpkgs.nixlore.dev>
References: <576063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576063/commits/dfb035a64942586c6d4c0d1ffcc3d629d74b9e3b
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyopenjtalk-plus/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
index 8bf2064a361a..d9f224d0acb6 100644
--- a/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
+++ b/pkgs/development/python-modules/pyopenjtalk-plus/default.nix
@@ -5,6 +5,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchgit,
+  fetchpatch,
   cmake,
   cython,
   numpy,
@@ -43,6 +44,12 @@ buildPythonPackage (finalAttrs: {
     (replaceVars ./tsqyomi_model_dir.patch {
       model_dir = finalAttrs.tsqyomiModelDir;
     })
+    (fetchpatch {
+      name = "fix-cython-3.3.0.patch";
+      url = "https://github.com/tsukumijima/pyopenjtalk-plus/commit/90b644f9e9d397882e6eafe4dcd1843a4fde6a63.patch";
+      includes = [ "tests/test_frontend.py" ];
+      hash = "sha256-Jb7T/bRUHxqwBLwV6xYC/teaFHm5GmqJxA7sCX+oiNI=";
+    })
   ];
 
   postPatch = ''
