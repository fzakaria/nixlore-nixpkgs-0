From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.daff: migrate to pyproject
Date: Mon, 07 Sep 2026 12:06:29 +0000
Message-ID: <560868.patch.05159f203376@nixpkgs.nixlore.dev>
In-Reply-To: <560868@nixpkgs.nixlore.dev>
References: <560868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560868/commits/05159f203376797404189519da8209f6576388c2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/daff/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/daff/default.nix b/pkgs/development/python-modules/daff/default.nix
index fe2cdb94db0d..2984043b81b9 100644
--- a/pkgs/development/python-modules/daff/default.nix
+++ b/pkgs/development/python-modules/daff/default.nix
@@ -2,18 +2,21 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "daff";
   version = "1.4.2";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-R/A5Htp+K1AR98ysAGuReKzLRlvLlKLJ8oQlf/9dJoY=";
   };
 
+  build-system = [ setuptools ];
+
   # there are no tests
   doCheck = false;
 
