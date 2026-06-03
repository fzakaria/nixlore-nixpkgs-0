From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.asyncio-rlock: migrate to pyproject
Date: Wed, 03 Jun 2026 14:55:05 +0000
Message-ID: <527600.patch.bec5b60ae1db@nixpkgs.nixlore.dev>
In-Reply-To: <527600@nixpkgs.nixlore.dev>
References: <527600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527600/commits/bec5b60ae1dbcb0c22ac77c826da2d16d758ea08
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyncio-rlock/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/asyncio-rlock/default.nix b/pkgs/development/python-modules/asyncio-rlock/default.nix
index 84643380f9f1..845e13f6f27d 100644
--- a/pkgs/development/python-modules/asyncio-rlock/default.nix
+++ b/pkgs/development/python-modules/asyncio-rlock/default.nix
@@ -2,12 +2,13 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "asyncio-rlock";
   version = "0.1.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "asyncio_rlock";
@@ -15,6 +16,8 @@ buildPythonPackage rec {
     sha256 = "7e29824331619873e10d5d99dcc46d7b8f196c4a11b203f4eeccc0c091039d43";
   };
 
+  build-system = [ setuptools ];
+
   # no tests on PyPI, no tags on GitLab
   doCheck = false;
 
