From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.collidoscope: remove `unittestCheckHook`
Date: Fri, 28 Aug 2026 09:48:00 +0000
Message-ID: <557333.patch.466c6f8fc20d@nixpkgs.nixlore.dev>
In-Reply-To: <557333@nixpkgs.nixlore.dev>
References: <557333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557333/commits/466c6f8fc20d1a8f3eb39348ab4cdc9c8a12e6c6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They depend un no longer exiting functionality, would love to remove the package fully but still needed by fontbakery
---
 pkgs/development/python-modules/collidoscope/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/python-modules/collidoscope/default.nix b/pkgs/development/python-modules/collidoscope/default.nix
index 3155d5690d76..b5f5e5090caf 100644
--- a/pkgs/development/python-modules/collidoscope/default.nix
+++ b/pkgs/development/python-modules/collidoscope/default.nix
@@ -9,8 +9,6 @@
   skia-pathops,
   tqdm,
   uharfbuzz,
-  unittestCheckHook,
-  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -38,13 +36,6 @@ buildPythonPackage rec {
     uharfbuzz
   ];
 
-  nativeCheckInputs = [ unittestCheckHook ];
-  unittestFlagsArray = [
-    "-s"
-    "test"
-    "-v"
-  ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = {
