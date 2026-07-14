From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.remi: unbreak with patch from upstream
Date: Tue, 14 Jul 2026 17:45:34 +0000
Message-ID: <541890.patch.36563fbe3252@nixpkgs.nixlore.dev>
In-Reply-To: <541890@nixpkgs.nixlore.dev>
References: <541890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541890/commits/36563fbe3252d0ed21afc66a959684a5e9080d50
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/336807445
---
 pkgs/development/python-modules/remi/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/remi/default.nix b/pkgs/development/python-modules/remi/default.nix
index 0db323c1c46a..c609f0a8db2a 100644
--- a/pkgs/development/python-modules/remi/default.nix
+++ b/pkgs/development/python-modules/remi/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   pytestCheckHook,
   matplotlib,
@@ -22,6 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-VQn+Uzp6oGSit8ot0e8B0C2N41Q8+J+o91skyVN1gDA=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "remote-pkg_resources-dependency.patch";
+      url = "https://github.com/rawpython/remi/commit/54b253ccd9d7e9626d8236ec4a8a32631ff2fca2.patch";
+      hash = "sha256-VyTc5jFmNRWnAQqEupBB87Xw86+e7VgMoQeUrBcY+mg=";
+    })
+  ];
+
   preCheck = ''
     # for some reason, REMI already deal with these using try blocks, but they fail
     substituteInPlace test/test_widget.py \
@@ -45,7 +54,6 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    setuptools # pkg_resources is referenced at runtime
     legacy-cgi
   ];
 
