From: "Adam Thompson-Sharpe" <hi@adamts.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.anki-mac-helper: fix build
Date: Tue, 13 Oct 2026 22:20:45 +0000
Message-ID: <573799.patch.f4c03a7c7fd4@nixpkgs.nixlore.dev>
In-Reply-To: <573799@nixpkgs.nixlore.dev>
References: <573799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573799/commits/f4c03a7c7fd41f19a2b54b48393f1c7ecaf20771
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was broken since the upstream version in pyproject.toml does not
match the version of Anki. At the time of writing, upstream Anki is at
version 26.09.3 while this package is at version 0.1.1.
---
 .../development/python-modules/anki-mac-helper/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
index 9197c5e2cdad..4507a46f93c6 100644
--- a/pkgs/development/python-modules/anki-mac-helper/default.nix
+++ b/pkgs/development/python-modules/anki-mac-helper/default.nix
@@ -4,6 +4,7 @@
   stdenv,
   anki,
   hatchling,
+  pyprojectVersionPatchHook,
   swift,
 }:
 
@@ -15,7 +16,11 @@ buildPythonPackage (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/qt/mac";
 
   build-system = [ hatchling ];
-  nativeBuildInputs = [ swift ];
+  nativeBuildInputs = [
+    # Rewrite upstream version to match main Anki version
+    pyprojectVersionPatchHook
+    swift
+  ];
 
   # This is intended to emulate github:ankitects/anki/qt/mac/helper_build.py,
   # but targets the platform directly instead of universal binary + lipo.
