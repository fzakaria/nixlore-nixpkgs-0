From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clickgen: migrate to pyproject
Date: Sat, 16 May 2026 01:37:15 +0000
Message-ID: <520684.patch.2bf8e5b7e40f@nixpkgs.nixlore.dev>
In-Reply-To: <520684@nixpkgs.nixlore.dev>
References: <520684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520684/commits/2bf8e5b7e40f85a456bcfa0f26447e64fd7758b7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clickgen/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clickgen/default.nix b/pkgs/development/python-modules/clickgen/default.nix
index be05f3666a83..fabd5ac9914f 100644
--- a/pkgs/development/python-modules/clickgen/default.nix
+++ b/pkgs/development/python-modules/clickgen/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   attrs,
   pillow,
   toml,
@@ -15,7 +16,7 @@
 buildPythonPackage rec {
   pname = "clickgen";
   version = "2.2.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ful1e5";
@@ -24,7 +25,9 @@ buildPythonPackage rec {
     hash = "sha256-yFEkE1VyeHBuebpsumc6CTvv2kpAw7XAWlyUlXibqz0=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     attrs
     numpy
     pillow
