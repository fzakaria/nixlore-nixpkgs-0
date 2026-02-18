From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.stanza: modernize and remove dependencies
Date: Wed, 18 Feb 2026 04:11:26 +0000
Message-ID: <491614.patch.2a52e41ba5ab@nixpkgs.nixlore.dev>
In-Reply-To: <491614@nixpkgs.nixlore.dev>
References: <491614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491614/commits/2a52e41ba5ab83156e0b0d428688512c37a53c6f
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to pyproject and use `finalAttrs` instead of a recursive
attribute set. Additionally, remove the following dependencies:

- toml: stanza will use tomllib when available (added in python 3.11), which
appears to be the minimum supported cpython in nix.
- six: upstream no longer requires six.
---
 .../python-modules/stanza/default.nix         | 29 +++++++++++--------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
index 9944f2d3d673..37b375d3ae46 100644
--- a/pkgs/development/python-modules/stanza/default.nix
+++ b/pkgs/development/python-modules/stanza/default.nix
@@ -1,47 +1,52 @@
 {
   lib,
   buildPythonPackage,
-  emoji,
   fetchFromGitHub,
+  # build-system
+  setuptools,
+  # dependencies
+  emoji,
   networkx,
   numpy,
   peft,
   protobuf,
   requests,
-  six,
-  toml,
   torch,
   tqdm,
   transformers,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "stanza";
   version = "1.11.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stanfordnlp";
     repo = "stanza";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-zY2+8QuPJTX/HSkE/gKMCWpSanKpYSGZeeYgb4eFuuw=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     emoji
     networkx
     numpy
     peft
     protobuf
     requests
-    six
-    toml
     torch
     tqdm
     transformers
   ];
 
-  # Tests require network access
+  # Most tests require resources from the network (models). Many of the ones that do run are slow
+  # and some of them fail.
+  #
+  # Maintaining a list of "tests we can actually run in CI" isn't feasible, there are WAY too many
+  # exceptions and no useful pytest marks.
   doCheck = false;
 
   pythonImportsCheck = [ "stanza" ];
@@ -49,8 +54,8 @@ buildPythonPackage rec {
   meta = {
     description = "Official Stanford NLP Python Library for Many Human Languages";
     homepage = "https://github.com/stanfordnlp/stanza/";
-    changelog = "https://github.com/stanfordnlp/stanza/releases/tag/v${version}";
+    changelog = "https://github.com/stanfordnlp/stanza/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ riotbib ];
   };
-}
+})
