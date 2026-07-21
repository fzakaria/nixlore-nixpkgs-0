From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.helpdev: enable tests
Date: Tue, 21 Jul 2026 22:47:47 +0000
Message-ID: <544361.patch.8cae7a3d3afe@nixpkgs.nixlore.dev>
In-Reply-To: <544361@nixpkgs.nixlore.dev>
References: <544361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544361/commits/8cae7a3d3afe7ad54c44f9f54d7dd12f8fcc35e0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/helpdev/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/helpdev/default.nix b/pkgs/development/python-modules/helpdev/default.nix
index 7a333de11353..16fa665cb55f 100644
--- a/pkgs/development/python-modules/helpdev/default.nix
+++ b/pkgs/development/python-modules/helpdev/default.nix
@@ -5,6 +5,8 @@
   importlib-metadata,
   psutil,
   setuptools,
+  pip,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -19,13 +21,17 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
+  postPatch = ''
+    substituteInPlace helpdev/__init__.py \
+      --replace-fail "'pip'," "'${lib.getExe pip}',"
+  '';
+
   dependencies = [
     importlib-metadata
     psutil
   ];
 
-  # No tests included in archive
-  doCheck = false;
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Extracts information about the Python environment easily";
