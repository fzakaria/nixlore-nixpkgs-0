From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wyoming-piper: add zeroconf dependency
Date: Wed, 10 Dec 2025 21:41:36 +0000
Message-ID: <469723.patch.89d57fd666ef@nixpkgs.nixlore.dev>
In-Reply-To: <469723@nixpkgs.nixlore.dev>
References: <469723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469723/commits/89d57fd666ef7b4c12bee6d15ee46d007771d46b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is undeclared and optional which is why I missed it.
---
 pkgs/by-name/wy/wyoming-piper/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index 6b80c53f061f..e45e4398911b 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -27,12 +27,15 @@ python3Packages.buildPythonApplication rec {
     "wyoming"
   ];
 
-  dependencies = with python3Packages; [
-    regex
-    piper-tts
-    sentence-stream
-    wyoming
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      regex
+      piper-tts
+      sentence-stream
+      wyoming
+    ]
+    ++ wyoming.optional-dependencies.zeroconf;
 
   pythonImportsCheck = [
     "wyoming_piper"
