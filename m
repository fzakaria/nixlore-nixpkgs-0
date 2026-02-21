From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.shellingham: fix for darwin by patching the absolute path to procps
Date: Sat, 21 Feb 2026 20:29:33 +0000
Message-ID: <492860.patch.3af4a2b8e14f@nixpkgs.nixlore.dev>
In-Reply-To: <492860@nixpkgs.nixlore.dev>
References: <492860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492860/commits/3af4a2b8e14f98ae1ff395b2cb854c31bf435989
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shellingham/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/shellingham/default.nix b/pkgs/development/python-modules/shellingham/default.nix
index 76bb8c18b3d3..5731146598cf 100644
--- a/pkgs/development/python-modules/shellingham/default.nix
+++ b/pkgs/development/python-modules/shellingham/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  procps,
   setuptools,
   pytest-mock,
   pytestCheckHook,
@@ -19,6 +20,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-xeBo3Ok+XPrHN4nQd7M8/11leSV/8z1f7Sj33+HFVtQ=";
   };
 
+  postPatch = ''
+    substituteInPlace src/shellingham/posix/ps.py \
+      --replace-fail \
+        'cmd = ["ps",' \
+        'cmd = ["${lib.getExe' procps "ps"}",'
+  '';
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
