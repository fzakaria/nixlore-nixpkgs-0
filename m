From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.u-msgpack-python: migrate to pyproject
Date: Sun, 30 Aug 2026 09:44:14 +0000
Message-ID: <557953.patch.3e730c954500@nixpkgs.nixlore.dev>
In-Reply-To: <557953@nixpkgs.nixlore.dev>
References: <557953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557953/commits/3e730c954500dfa76fd308987ec43e25686e47ff
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/u-msgpack-python/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/u-msgpack-python/default.nix b/pkgs/development/python-modules/u-msgpack-python/default.nix
index 3e1935cfd1dd..97f810c7aab3 100644
--- a/pkgs/development/python-modules/u-msgpack-python/default.nix
+++ b/pkgs/development/python-modules/u-msgpack-python/default.nix
@@ -2,6 +2,7 @@
   buildPythonPackage,
   lib,
   fetchPypi,
+  setuptools,
   glibcLocales,
   unittestCheckHook,
 }:
@@ -9,13 +10,15 @@
 buildPythonPackage rec {
   pname = "u-msgpack-python";
   version = "2.8.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-uAGoPW7XXm30HkRRi08qnCIdwtpLzVOA46D+2lILxho=";
   };
 
+  build-system = [ setuptools ];
+
   env.LC_ALL = "en_US.UTF-8";
 
   buildInputs = [ glibcLocales ];
