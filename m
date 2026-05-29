From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiopylgtv: migrate to pyproject
Date: Fri, 29 May 2026 21:58:59 +0000
Message-ID: <525733.patch.08df72918de3@nixpkgs.nixlore.dev>
In-Reply-To: <525733@nixpkgs.nixlore.dev>
References: <525733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525733/commits/08df72918de3198b2ffb94c3caf4c261213045b0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopylgtv/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopylgtv/default.nix b/pkgs/development/python-modules/aiopylgtv/default.nix
index 15e2b8707774..af2cea1c4765 100644
--- a/pkgs/development/python-modules/aiopylgtv/default.nix
+++ b/pkgs/development/python-modules/aiopylgtv/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   numpy,
+  setuptools,
   sqlitedict,
   websockets,
 }:
@@ -10,7 +11,7 @@
 buildPythonPackage rec {
   pname = "aiopylgtv";
   version = "0.4.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bendavid";
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-NkWJGy5QUrhpbARoscrXy/ilCjAz01YxeVTH0I+IjNM=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     numpy
     sqlitedict
     websockets
