From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pdbfixer: fix build
Date: Mon, 23 Mar 2026 05:39:34 +0000
Message-ID: <502410.patch.875e84c10a34@nixpkgs.nixlore.dev>
In-Reply-To: <502410@nixpkgs.nixlore.dev>
References: <502410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502410/commits/875e84c10a342b90e70c55dfbbe725044247990c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdbfixer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdbfixer/default.nix b/pkgs/development/python-modules/pdbfixer/default.nix
index ac71263ccfe0..7c2745e1b18c 100644
--- a/pkgs/development/python-modules/pdbfixer/default.nix
+++ b/pkgs/development/python-modules/pdbfixer/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   wheel,
+  legacy-cgi,
   numpy,
   openmm,
   pytestCheckHook,
@@ -21,12 +22,13 @@ buildPythonPackage rec {
     hash = "sha256-X2P5cWmdvAjY9dMFB+R21advkdYizR8PmevMPR0RR0o=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     wheel
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    legacy-cgi
     numpy
     openmm
   ];
