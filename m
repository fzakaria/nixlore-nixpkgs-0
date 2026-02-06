From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.home-assistant-chip-core: reduce dependencies
Date: Fri, 06 Feb 2026 16:13:08 +0000
Message-ID: <487673.patch.32fce129851e@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/32fce129851edc8f97f75871672f1193282a9128
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/home-assistant-chip-core/default.nix  | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-core/default.nix b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
index 24932e6b44e7..70d20bec4bde 100644
--- a/pkgs/development/python-modules/home-assistant-chip-core/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-core/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  aenum,
   home-assistant-chip-wheels,
   coloredlogs,
   construct,
@@ -9,8 +8,6 @@
   dacite,
   deprecation,
   ipdb,
-  mobly,
-  pygobject3,
   pyyaml,
   rich,
 }:
@@ -28,7 +25,6 @@ buildPythonPackage rec {
   '';
 
   dependencies = [
-    aenum
     coloredlogs
     construct
     cryptography
@@ -37,10 +33,7 @@ buildPythonPackage rec {
     pyyaml
     ipdb
     deprecation
-    mobly
-    pygobject3
-  ]
-  ++ home-assistant-chip-wheels.propagatedBuildInputs;
+  ];
 
   # only used for testing purposes, unsafe to use in production
   pythonRemoveDeps = [ "ecdsa" ];
