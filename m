From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.stanza: 1.11.0 -> 1.11.1
Date: Tue, 07 Apr 2026 04:33:56 +0000
Message-ID: <507478.patch.89ea8d7829e4@nixpkgs.nixlore.dev>
In-Reply-To: <507478@nixpkgs.nixlore.dev>
References: <507478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507478/commits/89ea8d7829e4e5f5724781e3f02b9cd31ee0a8b2
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/stanfordnlp/stanza/releases/tag/v1.11.1
---
 pkgs/development/python-modules/stanza/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stanza/default.nix b/pkgs/development/python-modules/stanza/default.nix
index ecdcb30b062f..b8aeb560448e 100644
--- a/pkgs/development/python-modules/stanza/default.nix
+++ b/pkgs/development/python-modules/stanza/default.nix
@@ -9,23 +9,25 @@
   networkx,
   numpy,
   peft,
+  platformdirs,
   protobuf,
   requests,
   torch,
   tqdm,
   transformers,
+  udtools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "stanza";
-  version = "1.11.0";
+  version = "1.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stanfordnlp";
     repo = "stanza";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zY2+8QuPJTX/HSkE/gKMCWpSanKpYSGZeeYgb4eFuuw=";
+    hash = "sha256-Rq+2DutK46Mc9HeMRsGt26raZiC7zjE9M4A6hLbTINk=";
   };
 
   build-system = [ setuptools ];
@@ -35,11 +37,13 @@ buildPythonPackage (finalAttrs: {
     networkx
     numpy
     peft
+    platformdirs
     protobuf
     requests
     torch
     tqdm
     transformers
+    udtools
   ];
 
   # Most tests require resources from the network (models). Many of the ones that do run are slow
