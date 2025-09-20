From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inflate64: 1.0.1 -> 1.0.2
Date: Sat, 20 Sep 2025 17:48:17 +0000
Message-ID: <444718.patch.baa274558e36@nixpkgs.nixlore.dev>
In-Reply-To: <444718@nixpkgs.nixlore.dev>
References: <444718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444718/commits/baa274558e369380ddd0ea81cc903f72ada5999a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://codeberg.org/miurahr/inflate64/src/tag/v1.0.2/docs/Changelog.rst#v1.0.2
---
 pkgs/development/python-modules/inflate64/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inflate64/default.nix b/pkgs/development/python-modules/inflate64/default.nix
index 35da809726c4..e844b2367110 100644
--- a/pkgs/development/python-modules/inflate64/default.nix
+++ b/pkgs/development/python-modules/inflate64/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitea,
+  nix-update-script,
   setuptools,
   setuptools-scm,
   pytestCheckHook,
@@ -9,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "inflate64";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitea {
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     owner = "miurahr";
     repo = "inflate64";
     tag = "v${version}";
-    hash = "sha256-deFx8NMbGLP51CdNvmZ25LQ5FLPBb1PB3QhGhIfTMfc=";
+    hash = "sha256-qYTkL37IzvrhYYwj6i6X8WRSQxprNKgBnQEYRnztzjA=";
   };
 
   build-system = [
@@ -33,6 +34,8 @@ buildPythonPackage rec {
     "inflate64"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Compress and decompress with Enhanced Deflate compression algorithm";
     homepage = "https://codeberg.org/miurahr/inflate64";
