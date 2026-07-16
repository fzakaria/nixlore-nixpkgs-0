From: "Ben Brown" <ben@demerara.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.detect-secrets: separate optional dependencies
Date: Thu, 16 Jul 2026 14:57:11 +0000
Message-ID: <542611.patch.47565ce05745@nixpkgs.nixlore.dev>
In-Reply-To: <542611@nixpkgs.nixlore.dev>
References: <542611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542611/commits/47565ce057453622280bcdabf93e6252937cf6f9
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This provides the means to install `detect-secrets` without the optional
dependencies that have thus far been installed by default. These
continue to be installed by default in order to not break any existing
usage.
---
 .../python-modules/detect-secrets/default.nix   | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index c4e5d6f7a439..9872a632efc0 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -13,6 +13,8 @@
   setuptools,
   unidiff,
   writableTmpDirAsHomeHook,
+  withGibberish ? true,
+  withWordList ? true,
 }:
 
 buildPythonPackage rec {
@@ -31,11 +33,20 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    gibberish-detector
     pyyaml
-    pyahocorasick
     requests
-  ];
+  ]
+  ++ lib.optionals withGibberish optional-dependencies.gibberish
+  ++ lib.optionals withWordList optional-dependencies.word_list;
+
+  optional-dependencies = {
+    gibberish = [
+      gibberish-detector
+    ];
+    word_list = [
+      pyahocorasick
+    ];
+  };
 
   nativeCheckInputs = [
     mock
