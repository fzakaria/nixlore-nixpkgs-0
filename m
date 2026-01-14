From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.untokenize: disable
Date: Wed, 14 Jan 2026 13:17:46 +0000
Message-ID: <480036.patch.664ba4394e87@nixpkgs.nixlore.dev>
In-Reply-To: <480036@nixpkgs.nixlore.dev>
References: <480036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480036/commits/664ba4394e8732baacd9eea16d53403dcaf1f3ee
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with

    AttributeError: 'Constant' object has no attribute 's'
---
 pkgs/development/python-modules/untokenize/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/untokenize/default.nix b/pkgs/development/python-modules/untokenize/default.nix
index be7c41eed599..b12a9f382db7 100644
--- a/pkgs/development/python-modules/untokenize/default.nix
+++ b/pkgs/development/python-modules/untokenize/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
   unittestCheckHook,
 }:
 
@@ -10,6 +11,9 @@ buildPythonPackage rec {
   version = "0.1.1";
   format = "setuptools";
 
+  # https://github.com/myint/untokenize/issues/4
+  disabled = pythonAtLeast "3.14";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "3865dbbbb8efb4bb5eaa72f1be7f3e0be00ea8b7f125c69cbd1f5fda926f37a2";
