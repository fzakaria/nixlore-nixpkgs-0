From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow-metadata: 1.17.2 -> 1.17.3
Date: Thu, 08 Jan 2026 23:46:59 +0000
Message-ID: <478232.patch.769a8c9c880a@nixpkgs.nixlore.dev>
In-Reply-To: <478232@nixpkgs.nixlore.dev>
References: <478232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478232/commits/769a8c9c880a03e3e45deca017322ebf07e9269e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tensorflow/metadata/compare/v1.17.2...v1.17.3

Changelog: https://github.com/tensorflow/metadata/releases/tag/v1.17.3
---
 .../python-modules/tensorflow-metadata/default.nix   | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-metadata/default.nix b/pkgs/development/python-modules/tensorflow-metadata/default.nix
index 8a1352b704d8..c9cd7fae87f3 100644
--- a/pkgs/development/python-modules/tensorflow-metadata/default.nix
+++ b/pkgs/development/python-modules/tensorflow-metadata/default.nix
@@ -12,16 +12,16 @@
   protobuf,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "tensorflow-metadata";
-  version = "1.17.2";
+  version = "1.17.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tensorflow";
     repo = "metadata";
-    tag = "v${version}";
-    hash = "sha256-YqFQOm8K4WFUlpWqkZm8pZpfupf7ZtJTODJodjLnzK4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-4xj2JfQryGy7a9ho9/JJtyg+0H5VLQzq9JevOmOWJZk=";
   };
 
   patches = [ ./build.patch ];
@@ -54,8 +54,8 @@ buildPythonPackage rec {
   meta = {
     description = "Standard representations for metadata that are useful when training machine learning models with TensorFlow";
     homepage = "https://github.com/tensorflow/metadata";
-    changelog = "https://github.com/tensorflow/metadata/releases/tag/v${version}";
+    changelog = "https://github.com/tensorflow/metadata/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ndl ];
   };
-}
+})
