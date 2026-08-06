From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bytewax: change out myst-docutils for myst-parser
Date: Thu, 06 Aug 2026 09:52:54 +0000
Message-ID: <549827.patch.aea3653076db@nixpkgs.nixlore.dev>
In-Reply-To: <549827@nixpkgs.nixlore.dev>
References: <549827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549827/commits/aea3653076dbecf781e0a5ac829afaac74d3dc86
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

myst-docutils is currently identical to myst-parser in Nixpkgs, but broken.
---
 pkgs/development/python-modules/bytewax/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
index 37dea5088b6d..d4b48bf479ab 100644
--- a/pkgs/development/python-modules/bytewax/default.nix
+++ b/pkgs/development/python-modules/bytewax/default.nix
@@ -22,7 +22,7 @@
   confluent-kafka,
 
   # test
-  myst-docutils,
+  myst-parser,
   pytestCheckHook,
   pytest-benchmark,
 }:
@@ -80,7 +80,7 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
-    myst-docutils
+    myst-parser
     pytestCheckHook
     pytest-benchmark
   ]
@@ -95,7 +95,7 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # depends on an old myst-docutils version
+    # depends on an old myst-parser version
     "docs"
   ];
 
