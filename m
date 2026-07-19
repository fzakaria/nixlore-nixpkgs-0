From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awkward-cpp: enable tests
Date: Sun, 19 Jul 2026 00:39:07 +0000
Message-ID: <543369.patch.15326b8605fe@nixpkgs.nixlore.dev>
In-Reply-To: <543369@nixpkgs.nixlore.dev>
References: <543369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543369/commits/15326b8605fe47eba6fc92a462f35375dedecee9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awkward-cpp/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/awkward-cpp/default.nix b/pkgs/development/python-modules/awkward-cpp/default.nix
index e951dd2aa04e..459776589ddb 100644
--- a/pkgs/development/python-modules/awkward-cpp/default.nix
+++ b/pkgs/development/python-modules/awkward-cpp/default.nix
@@ -11,6 +11,8 @@
 
   # dependencies
   numpy,
+
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -38,6 +40,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "awkward_cpp" ];
 
+  nativeCheckInputs = [ pytestCheckHook ];
+
   meta = {
     description = "CPU kernels and compiled extensions for Awkward Array";
     homepage = "https://github.com/scikit-hep/awkward";
