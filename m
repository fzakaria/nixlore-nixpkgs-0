From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pyinstaller-versionfile: migrate to pyproject
Date: Mon, 03 Aug 2026 21:57:14 +0000
Message-ID: <548950.patch.ae27c56e18c9@nixpkgs.nixlore.dev>
In-Reply-To: <548950@nixpkgs.nixlore.dev>
References: <548950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548950/commits/ae27c56e18c9d75d0ed1d753922610f76847443b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyinstaller-versionfile/default.nix     | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyinstaller-versionfile/default.nix b/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
index 295894446e06..7adaae611191 100644
--- a/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
+++ b/pkgs/development/python-modules/pyinstaller-versionfile/default.nix
@@ -5,13 +5,14 @@
   packaging,
   jinja2,
   pyyaml,
+  poetry-core,
 }:
 
 buildPythonPackage rec {
   pname = "pyinstaller-versionfile";
   version = "3.0.1";
 
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "DudeNr33";
@@ -24,7 +25,9 @@ buildPythonPackage rec {
     touch requirements.txt
   '';
 
-  propagatedBuildInputs = [
+  build-system = [ poetry-core ];
+
+  dependencies = [
     packaging
     jinja2
     pyyaml
