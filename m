From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.ai-edge-litert: fix build
Date: Wed, 03 Jun 2026 20:03:54 +0000
Message-ID: <527714.patch.389603ab8a4e@nixpkgs.nixlore.dev>
In-Reply-To: <527714@nixpkgs.nixlore.dev>
References: <527714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527714/commits/389603ab8a4ef14b6a530d69d828b42f869b1279
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the normalized install paths for openvino the autopatchElfHook can
now find libopenvino.so.2620 from the lib output by itself.
---
 .../development/python-modules/ai-edge-litert/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ai-edge-litert/default.nix b/pkgs/development/python-modules/ai-edge-litert/default.nix
index a3a177b28e39..2ff94fab2e96 100644
--- a/pkgs/development/python-modules/ai-edge-litert/default.nix
+++ b/pkgs/development/python-modules/ai-edge-litert/default.nix
@@ -49,6 +49,10 @@ buildPythonPackage {
 
   nativeBuildInputs = [ autoPatchelfHook ];
 
+  buildInputs = [
+    openvino-native
+  ];
+
   dependencies = [
     backports-strenum
     flatbuffers
@@ -72,10 +76,6 @@ buildPythonPackage {
     "backports.strenum"
   ];
 
-  postFixup = ''
-    addAutoPatchelfSearchPath ${openvino-native}/runtime/lib/
-  '';
-
   pythonImportsCheck = [
     "ai_edge_litert"
     "ai_edge_litert.interpreter"
