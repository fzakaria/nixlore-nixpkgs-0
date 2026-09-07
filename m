From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.django-pglocks: migrate to pyproject
Date: Mon, 07 Sep 2026 11:50:08 +0000
Message-ID: <560857.patch.eb956e2bdb1c@nixpkgs.nixlore.dev>
In-Reply-To: <560857@nixpkgs.nixlore.dev>
References: <560857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560857/commits/eb956e2bdb1c706f47d003c294eb4265bd603cde
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/django-pglocks/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-pglocks/default.nix b/pkgs/development/python-modules/django-pglocks/default.nix
index 0142c0d5bcef..81503551af01 100644
--- a/pkgs/development/python-modules/django-pglocks/default.nix
+++ b/pkgs/development/python-modules/django-pglocks/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   django,
   six,
 }:
@@ -9,7 +10,7 @@
 buildPythonPackage rec {
   pname = "django-pglocks";
   version = "1.0.4";
-  format = "setuptools";
+  pyproject = true;
 
   meta = {
     description = "PostgreSQL locking context managers and functions for Django";
@@ -22,8 +23,10 @@ buildPythonPackage rec {
     sha256 = "3c47c66fbfbd268ef46269673a0516a039539b0972b8ed2ec9cfee44c4b65523";
   };
 
+  build-system = [ setuptools ];
+
   buildInputs = [ django ];
-  propagatedBuildInputs = [
+  dependencies = [
     django
     six
   ];
