From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxext-rediraffe: fix build
Date: Thu, 19 Mar 2026 23:45:46 +0000
Message-ID: <501461.patch.29705b6cf653@nixpkgs.nixlore.dev>
In-Reply-To: <501461@nixpkgs.nixlore.dev>
References: <501461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501461/commits/29705b6cf65362a0a412707635444679de20116e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxext-rediraffe/default.nix   | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
index 77d4de2bf8da..0f7c48830a24 100644
--- a/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
+++ b/pkgs/development/python-modules/sphinxext-rediraffe/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   sphinx,
-  setuptools,
+  flit-core,
 }:
 
 buildPythonPackage rec {
@@ -18,15 +18,7 @@ buildPythonPackage rec {
     hash = "sha256-OW+MNQbPfJa8+jcpWZxTKD+EAv1gyo5tmcYAGba4u3c=";
   };
 
-  postPatch = ''
-    # Fixes "packaging.version.InvalidVersion: Invalid version: 'main'"
-    substituteInPlace setup.py \
-      --replace-fail 'version = "main"' 'version = "${version}"'
-  '';
-
-  build-system = [
-    setuptools
-  ];
+  build-system = [ flit-core ];
 
   dependencies = [
     sphinx
