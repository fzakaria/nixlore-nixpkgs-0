From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tadasets: migrate to pyproject
Date: Thu, 06 Aug 2026 21:52:44 +0000
Message-ID: <550005.patch.587ff7fc9125@nixpkgs.nixlore.dev>
In-Reply-To: <550005@nixpkgs.nixlore.dev>
References: <550005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550005/commits/587ff7fc9125d71fd5e3c291008b0dab394a376e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tadasets/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tadasets/default.nix b/pkgs/development/python-modules/tadasets/default.nix
index e38bc495a64f..98e6d8ec4154 100644
--- a/pkgs/development/python-modules/tadasets/default.nix
+++ b/pkgs/development/python-modules/tadasets/default.nix
@@ -5,20 +5,23 @@
   numpy,
   matplotlib,
   pytest,
+  setuptools,
   scipy,
 }:
 
 buildPythonPackage rec {
   pname = "tadasets";
   version = "0.2.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-C+l19J0PHjZTlzAhXbojicaOyr/gjN8fuH7cLyb449w=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numpy
     matplotlib
   ];
