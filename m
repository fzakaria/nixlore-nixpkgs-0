From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.srvlookup: migrate to pyproject
Date: Sun, 30 Aug 2026 11:49:40 +0000
Message-ID: <557989.patch.c52e164f4516@nixpkgs.nixlore.dev>
In-Reply-To: <557989@nixpkgs.nixlore.dev>
References: <557989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557989/commits/c52e164f451624c683fda4f6d4512f40f549f719
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 pkgs/development/python-modules/srvlookup/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/srvlookup/default.nix b/pkgs/development/python-modules/srvlookup/default.nix
index 1cffb179eee2..8a3e616d8a4b 100644
--- a/pkgs/development/python-modules/srvlookup/default.nix
+++ b/pkgs/development/python-modules/srvlookup/default.nix
@@ -3,13 +3,14 @@
   buildPythonPackage,
   dnspython,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "srvlookup";
   version = "3.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gmr";
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-iXbi25HsoNX0hnhwZoFik5ddlJ7i+xml3HGaezj3jgY=";
   };
 
-  propagatedBuildInputs = [ dnspython ];
+  build-system = [ setuptools ];
+
+  dependencies = [ dnspython ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
