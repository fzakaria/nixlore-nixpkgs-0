From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.chirpstack-api: migrate to pyproject
Date: Sun, 07 Jun 2026 14:26:00 +0000
Message-ID: <529149.patch.604abf51c26f@nixpkgs.nixlore.dev>
In-Reply-To: <529149@nixpkgs.nixlore.dev>
References: <529149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529149/commits/604abf51c26f457e348511c25426088b3fe8234d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chirpstack-api/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/chirpstack-api/default.nix b/pkgs/development/python-modules/chirpstack-api/default.nix
index 6565cafabb43..bea81c68af52 100644
--- a/pkgs/development/python-modules/chirpstack-api/default.nix
+++ b/pkgs/development/python-modules/chirpstack-api/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   google-api-core,
   grpcio,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "chirpstack-api";
   version = "3.12.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brocaar";
@@ -20,7 +21,9 @@ buildPythonPackage rec {
 
   sourceRoot = "${src.name}/python/src";
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     google-api-core
     grpcio
   ];
