From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hepuints: fix build
Date: Mon, 23 Mar 2026 06:42:26 +0000
Message-ID: <502435.patch.183187992153@nixpkgs.nixlore.dev>
In-Reply-To: <502435@nixpkgs.nixlore.dev>
References: <502435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502435/commits/183187992153c5f8c6ac05428b39d2001b313492
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should have been part of the automatic update done in 34e3f7b34046.

Co-Authored-By: Doron Behar <doron.behar@gmail.com>
---
 pkgs/development/python-modules/hepunits/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hepunits/default.nix b/pkgs/development/python-modules/hepunits/default.nix
index b6af6a2d77d8..4be20fde7345 100644
--- a/pkgs/development/python-modules/hepunits/default.nix
+++ b/pkgs/development/python-modules/hepunits/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   hatch-vcs,
   hatchling,
+  pint,
   pytestCheckHook,
 }:
 
@@ -22,7 +23,10 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pint
+  ];
 
   meta = {
     description = "Units and constants in the HEP system of units";
