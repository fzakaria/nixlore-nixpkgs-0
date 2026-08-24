From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.stemming: modernize
Date: Mon, 24 Aug 2026 22:12:10 +0000
Message-ID: <556235.patch.d43eb5656668@nixpkgs.nixlore.dev>
In-Reply-To: <556235@nixpkgs.nixlore.dev>
References: <556235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556235/commits/d43eb56566686beca430a75542caf15c6e9d8242
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/stemming/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/stemming/default.nix b/pkgs/development/python-modules/stemming/default.nix
index 59a82280ef96..6f1dcac5822d 100644
--- a/pkgs/development/python-modules/stemming/default.nix
+++ b/pkgs/development/python-modules/stemming/default.nix
@@ -4,15 +4,11 @@
   fetchFromGitHub,
   setuptools,
 }:
-let
+buildPythonPackage {
   pname = "stemming";
   version = "1.0.1";
-in
-buildPythonPackage {
-  inherit version pname;
   pyproject = true;
 
-  # Pypi source package doesn't contain tests
   src = fetchFromGitHub {
     owner = "nmstoker";
     repo = "stemming";
@@ -24,6 +20,8 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "stemming" ];
 
+  doCheck = false; # source doesn't contain tests
+
   meta = {
     description = "Python implementations of various stemming algorithms";
     homepage = "https://github.com/nmstoker/stemming";
