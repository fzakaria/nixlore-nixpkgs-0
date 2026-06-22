From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.dissect-target: 3.24 -> 3.25.1
Date: Mon, 22 Jun 2026 20:12:47 +0000
Message-ID: <534366.patch.19f3ead62178@nixpkgs.nixlore.dev>
In-Reply-To: <534366@nixpkgs.nixlore.dev>
References: <534366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534366/commits/19f3ead62178c65df8fe2cf41bb512bcd3f4135e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fox-it/dissect.target/compare/3.24...3.25.1

Changelog: https://github.com/fox-it/dissect.target/releases/tag/3.25.1
---
 .../development/python-modules/dissect-target/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-target/default.nix b/pkgs/development/python-modules/dissect-target/default.nix
index b8da32ecded7..4b830fff2420 100644
--- a/pkgs/development/python-modules/dissect-target/default.nix
+++ b/pkgs/development/python-modules/dissect-target/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   asn1crypto,
+  backports-zstd,
   buildPythonPackage,
   defusedxml,
   dissect-btrfs,
@@ -40,19 +41,18 @@
   setuptools-scm,
   structlog,
   yara-python,
-  zstandard,
 }:
 
 buildPythonPackage rec {
   pname = "dissect-target";
-  version = "3.24";
+  version = "3.25.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.target";
     tag = version;
-    hash = "sha256-i1oA7UVo880dHJkf19YRcmPV3Lwp1a8RokfRNDZ9gG0=";
+    hash = "sha256-vFVKnzlzXWvNt2/oNsV2oBBHX+LHzAAzP6gz5fFNTWY=";
     fetchLFS = true;
   };
 
@@ -86,6 +86,7 @@ buildPythonPackage rec {
   optional-dependencies = {
     full = [
       asn1crypto
+      backports-zstd
       dissect-btrfs
       dissect-cim
       dissect-clfs
@@ -104,7 +105,6 @@ buildPythonPackage rec {
       pycryptodome
       ruamel-yaml
       yara-python
-      zstandard
     ];
     yara = [ yara-python ] ++ optional-dependencies.full;
     smb = [ impacket ] ++ optional-dependencies.full;
