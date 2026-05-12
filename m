From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.black-macchiato: migration to pyproject
Date: Tue, 12 May 2026 22:54:40 +0000
Message-ID: <519572.patch.606a66588bf0@nixpkgs.nixlore.dev>
In-Reply-To: <519572@nixpkgs.nixlore.dev>
References: <519572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519572/commits/606a66588bf078a0559b650b18c3ee7a94d857de
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/black-macchiato/default.nix            | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/black-macchiato/default.nix b/pkgs/development/python-modules/black-macchiato/default.nix
index 7d7eb60e470a..36f5d101c686 100644
--- a/pkgs/development/python-modules/black-macchiato/default.nix
+++ b/pkgs/development/python-modules/black-macchiato/default.nix
@@ -5,12 +5,13 @@
   pytestCheckHook,
   black,
   fetchpatch,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "black-macchiato";
   version = "1.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wbolster";
@@ -27,11 +28,12 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [ black ];
+  build-system = [ setuptools ];
+
+  dependencies = [ black ];
 
   nativeCheckInputs = [
     pytestCheckHook
-    black
   ];
 
   pythonImportsCheck = [ "black" ];
