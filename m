From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pybind11: 2.13.6 -> 3.0.1
Date: Sat, 04 Oct 2025 14:55:17 +0000
Message-ID: <448553.patch.4d707a3da8e4@nixpkgs.nixlore.dev>
In-Reply-To: <448553@nixpkgs.nixlore.dev>
References: <448553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448553/commits/4d707a3da8e47c3ad7c27036a39bfdf7280ea53e
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybind11/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index e4ba0f17a025..e91dd6d794d0 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -15,6 +15,7 @@
   pytestCheckHook,
   libxcrypt,
   makeSetupHook,
+  scikit-build-core,
 }:
 let
   setupHook = makeSetupHook {
@@ -29,20 +30,21 @@ let
 in
 buildPythonPackage rec {
   pname = "pybind11";
-  version = "2.13.6";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pybind";
     repo = "pybind11";
     tag = "v${version}";
-    hash = "sha256-SNLdtrOjaC3lGHN9MAqTf51U9EzNKQLyTMNPe0GcdrU=";
+    hash = "sha256-ZiwNGsE1FOkhnWv/1ib1akhQ4FZvrXRCDnnBZoPp6r4=";
   };
 
   build-system = [
     cmake
     ninja
     setuptools
+    scikit-build-core
   ];
 
   buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
