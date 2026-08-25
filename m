From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] piper-tts: enable japanese support
Date: Tue, 25 Aug 2026 13:08:08 +0000
Message-ID: <556403.patch.1a619535dd7f@nixpkgs.nixlore.dev>
In-Reply-To: <556403@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403/commits/1a619535dd7f02677a555541e53d96f7f0872999
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piper-tts/package.nix | 28 ++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/pi/piper-tts/package.nix b/pkgs/by-name/pi/piper-tts/package.nix
index fd3f5c27d9fd..68f4a22eb9b5 100644
--- a/pkgs/by-name/pi/piper-tts/package.nix
+++ b/pkgs/by-name/pi/piper-tts/package.nix
@@ -10,9 +10,10 @@
   espeak-ng,
 
   # extras
-  withTrain ? true,
-  withHTTP ? true,
   withAlignment ? true,
+  withHTTP ? true,
+  withJapanese ? true,
+  withTrain ? true,
 }:
 
 let
@@ -81,11 +82,21 @@ python3Packages.buildPythonApplication rec {
       onnxruntime
       pathvalidate
     ]
-    ++ lib.optionals withTrain optional-dependencies.train
+    ++ lib.optionals withAlignment optional-dependencies.alignment
     ++ lib.optionals withHTTP optional-dependencies.http
-    ++ lib.optionals withAlignment optional-dependencies.alignment;
+    ++ lib.optionals withJapanese optional-dependencies.ja
+    ++ lib.optionals withTrain optional-dependencies.train;
 
   optional-dependencies = {
+    alignment = with python3Packages; [
+      onnx
+    ];
+    http = with python3Packages; [
+      flask
+    ];
+    ja = with python3Packages; [
+      pyopenjtalk-plus
+    ];
     train =
       with python3Packages;
       [
@@ -99,21 +110,12 @@ python3Packages.buildPythonApplication rec {
         torch
       ]
       ++ jsonargparse.optional-dependencies.signatures;
-    http = with python3Packages; [
-      flask
-    ];
-    alignment = with python3Packages; [
-      onnx
-    ];
     zh = with python3Packages; [
       # g2pw # not packaged
       transformers
       sentence-stream
       unicode-rbnf
     ];
-    ja = [
-      # pyopenjtalk-plus # not packaged
-    ];
   };
 
   postInstall = ''
