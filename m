From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioredis: migrate to pyproject
Date: Wed, 15 Jul 2026 05:01:46 +0000
Message-ID: <542072.patch.00f1b2674f52@nixpkgs.nixlore.dev>
In-Reply-To: <542072@nixpkgs.nixlore.dev>
References: <542072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542072/commits/00f1b2674f521daf2c1237ffbf6ccb8c5c4002bf
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioredis/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
index 3541a6b1f56c..dc75353da8cc 100644
--- a/pkgs/development/python-modules/aioredis/default.nix
+++ b/pkgs/development/python-modules/aioredis/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchpatch,
   fetchPypi,
+  setuptools,
   async-timeout,
   typing-extensions,
   hiredis,
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "aioredis";
   version = "2.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
@@ -29,7 +30,9 @@ buildPythonPackage rec {
     })
   ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     async-timeout
     typing-extensions
   ]
