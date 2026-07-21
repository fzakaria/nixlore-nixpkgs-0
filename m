From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.interegular: migrate to pyproject
Date: Tue, 21 Jul 2026 22:58:36 +0000
Message-ID: <544365.patch.1b5c8dcc7e3d@nixpkgs.nixlore.dev>
In-Reply-To: <544365@nixpkgs.nixlore.dev>
References: <544365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544365/commits/1b5c8dcc7e3dc1b9630c38c672ac3ea8794e9cf6
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/interegular/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/interegular/default.nix b/pkgs/development/python-modules/interegular/default.nix
index cc5a193a52c8..b5eabd8f39f3 100644
--- a/pkgs/development/python-modules/interegular/default.nix
+++ b/pkgs/development/python-modules/interegular/default.nix
@@ -2,17 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "interegular";
   version = "0.3.3";
-  format = "setuptools";
+  pyproject = true;
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-2baXshs0iEcROZug8DdpFLgYmc5nADJIbQ0Eg0SnZgA=";
   };
 
+  build-system = [ setuptools ];
+
   pythonImportsCheck = [ "interegular" ];
 
   meta = {
