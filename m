From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioemonitor: migrate to pyproject
Date: Wed, 27 May 2026 21:25:56 +0000
Message-ID: <525020.patch.027a66e5fdfb@nixpkgs.nixlore.dev>
In-Reply-To: <525020@nixpkgs.nixlore.dev>
References: <525020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525020/commits/027a66e5fdfbac6a6d98e3e5e2bd230f90a04d1e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioemonitor/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioemonitor/default.nix b/pkgs/development/python-modules/aioemonitor/default.nix
index afece48e23da..068ee031381c 100644
--- a/pkgs/development/python-modules/aioemonitor/default.nix
+++ b/pkgs/development/python-modules/aioemonitor/default.nix
@@ -7,13 +7,14 @@
   pytest-asyncio,
   pytest-raises,
   pytestCheckHook,
+  setuptools,
   xmltodict,
 }:
 
 buildPythonPackage rec {
   pname = "aioemonitor";
   version = "1.0.5";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bdraco";
@@ -22,7 +23,9 @@ buildPythonPackage rec {
     sha256 = "0h8zqqy8v8r1fl9bp3m8icr2sy44p0mbfl1hbb0zni17r9r50dhn";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     xmltodict
   ];
