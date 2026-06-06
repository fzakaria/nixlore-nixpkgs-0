From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.blobfile: migrate to pyproject
Date: Sat, 06 Jun 2026 14:59:59 +0000
Message-ID: <528822.patch.aaf3376a9302@nixpkgs.nixlore.dev>
In-Reply-To: <528822@nixpkgs.nixlore.dev>
References: <528822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528822/commits/aaf3376a93021b96d79058994a7ba0b17d57cd6c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blobfile/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blobfile/default.nix b/pkgs/development/python-modules/blobfile/default.nix
index 89c65b4c6633..b79f80b73661 100644
--- a/pkgs/development/python-modules/blobfile/default.nix
+++ b/pkgs/development/python-modules/blobfile/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   filelock,
   lxml,
   pycryptodomex,
@@ -11,7 +12,7 @@
 buildPythonPackage rec {
   pname = "blobfile";
   version = "3.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "christopher-hesse";
@@ -20,7 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-aTHEJ1P+v9IWXPg9LN+KG1TlEVJh0qTl8J41iWpoPWk=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     pycryptodomex
     filelock
     urllib3
