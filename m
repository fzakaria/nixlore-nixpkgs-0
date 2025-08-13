From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.lima: refactor
Date: Wed, 13 Aug 2025 18:14:42 +0000
Message-ID: <433448.patch.18710ea8b045@nixpkgs.nixlore.dev>
In-Reply-To: <433448@nixpkgs.nixlore.dev>
References: <433448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433448/commits/18710ea8b0458b7e714ba08cd456c02ab937ea4c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lima/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lima/default.nix b/pkgs/development/python-modules/lima/default.nix
index 76a47923b779..9244b2630f4e 100644
--- a/pkgs/development/python-modules/lima/default.nix
+++ b/pkgs/development/python-modules/lima/default.nix
@@ -2,26 +2,30 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  isPy3k,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "lima";
   version = "0.5";
-  format = "setuptools";
-  disabled = !isPy3k;
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0qqj0053r77ppkcyyk2fhpaxjzsl1h98nf9clpny6cs66sdl241v";
+    hash = "sha256-OxBBmzZGM+PtpSw5ixIMVH/Z1YVOTO/ZvPecPAoAEmM=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
+  pythonImportsCheck = [ "lima" ];
+
   meta = with lib; {
-    description = "Lightweight Marshalling of Python 3 Objects";
+    description = "Lightweight Marshalling of Python Objects";
     homepage = "https://github.com/b6d/lima";
+    changelog = "https://github.com/b6d/lima/blob/${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ zhaofengli ];
   };
