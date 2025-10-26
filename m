From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.clldutils: use unversioned bibtexparser
Date: Sun, 26 Oct 2025 03:00:57 +0000
Message-ID: <455704.patch.4ca6fa7dc8fd@nixpkgs.nixlore.dev>
In-Reply-To: <455704@nixpkgs.nixlore.dev>
References: <455704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455704/commits/4ca6fa7dc8fddef215461d1f6b85f1a5be996ffa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages' dependencies may only contain unversioned attributes.
---
 pkgs/development/python-modules/clldutils/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
index 1dc7cc8de508..93e318059b08 100644
--- a/pkgs/development/python-modules/clldutils/default.nix
+++ b/pkgs/development/python-modules/clldutils/default.nix
@@ -4,7 +4,7 @@
   buildPythonPackage,
   colorlog,
   fetchFromGitHub,
-  bibtexparser_2,
+  bibtexparser,
   git,
   lxml,
   markdown,
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   dependencies = [
     attrs
-    bibtexparser_2
+    bibtexparser
     colorlog
     lxml
     markdown
@@ -55,6 +55,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    broken = lib.versionOlder bibtexparser.version "2";
     changelog = "https://github.com/clld/clldutils/blob/${src.tag}/CHANGES.md";
     description = "Utilities for clld apps without the overhead of requiring pyramid, rdflib et al";
     homepage = "https://github.com/clld/clldutils";
