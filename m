From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.anki-mac-helper: drop pyprojectVersionPatchHook
Date: Fri, 06 Nov 2026 14:26:57 +0000
Message-ID: <584031.patch.09e12b04a0a8@nixpkgs.nixlore.dev>
In-Reply-To: <584031@nixpkgs.nixlore.dev>
References: <584031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584031/commits/09e12b04a0a84b0907d57d2581233ec11654fc5f
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two conflicting changes seem to have been added to fix the
`anki-mac-helper` build: one in af51f90a4f9c5aa67f3889bf12eec30ca9bb874a
to add its own version (which differs from the main Anki),
and one in f4c03a7c7fd41f19a2b54b48393f1c7ecaf20771 which uses
`pyprojectVersionPatchHook` to make the helper's version match Anki.

This commit keeps the former, since upstream versions the helper
separately from Anki.
---
 .../development/python-modules/anki-mac-helper/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 63ef7380fc28..75a7008bb8b4 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -4,7 +4,6 @@
   stdenv,
   anki,
   hatchling,
-  pyprojectVersionPatchHook,
   swift,
 }:
 
@@ -17,11 +16,7 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/qt/mac";
 
   build-system = [ hatchling ];
-  nativeBuildInputs = [
-    # Rewrite upstream version to match main Anki version
-    pyprojectVersionPatchHook
-    swift
-  ];
+  nativeBuildInputs = [ swift ];
 
   # This is intended to emulate github:ankitects/anki/qt/mac/helper_build.py,
   # but targets the platform directly instead of universal binary + lipo.
