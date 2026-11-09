From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zensical: 0.0.72 -> 0.1.0
Date: Mon, 09 Nov 2026 23:17:45 +0000
Message-ID: <585771.patch.dccc4b3a718d@nixpkgs.nixlore.dev>
In-Reply-To: <585771@nixpkgs.nixlore.dev>
References: <585771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585771/commits/dccc4b3a718d4b69fc52903d796270a6490ab893
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zensical/zensical/releases/tag/v0.1.0
---
 .../python-modules/zensical/default.nix       | 32 +++++++++++++------
 1 file changed, 23 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/zensical/default.nix b/pkgs/development/python-modules/zensical/default.nix
index 5c3b0cfe125b..2b02151e6e4f 100644
--- a/pkgs/development/python-modules/zensical/default.nix
+++ b/pkgs/development/python-modules/zensical/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  hatchling,
   rustPlatform,
   versionCheckHook,
 
@@ -19,20 +20,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zensical";
-  version = "0.0.72";
+  version = "0.1.0";
   pyproject = true;
 
-  # We fetch from PyPi, because GitHub repo does not contain all sources.
-  # The publish process also copies in assets from zensical/ui.
-  # We could combine sources, but then nix-update won't work.
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-KAH82Lrsbk0UraET4DpvtMbsLvolGNwK6U7lTtcclPE=";
+  src = fetchFromGitHub {
+    owner = "zensical";
+    repo = "zensical";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-dhNQe6fnKeEN/8LmMWWAP6dyFsB5iUKLdsYKQiyP5Go=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-jedNaGBR3sjVt5CrNlTgDax0KmFnqJEgkMsBiGWHhPc=";
+    hash = "sha256-sVAWbIii0f+murNRcEy7w/+BR7/mrjqBhMop7DYdmmM=";
   };
 
   nativeBuildInputs = with rustPlatform; [
@@ -40,7 +40,21 @@ buildPythonPackage (finalAttrs: {
     cargoSetupHook
   ];
 
+  ui = buildPythonPackage (finalAttrs: {
+    pname = "zensical-ui";
+    version = "0.0.41";
+    pyproject = true;
+    src = fetchFromGitHub {
+      owner = "zensical";
+      repo = "ui";
+      rev = "v${finalAttrs.version}";
+      hash = "sha256-pgygAqMMRQckjFmfEhG3p6YHcQUGs1M7drEMvSEbt24=";
+    };
+    build-system = [ hatchling ];
+  });
+
   dependencies = [
+    finalAttrs.ui
     click
     deepmerge
     jinja2
