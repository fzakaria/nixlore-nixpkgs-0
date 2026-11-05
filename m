From: "brudel" <brudel13742@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] gnome-frog: fix mcp compatibility
Date: Thu, 05 Nov 2026 03:09:37 +0000
Message-ID: <583437.patch.c4dcf83a2745@nixpkgs.nixlore.dev>
In-Reply-To: <583437@nixpkgs.nixlore.dev>
References: <583437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583437/commits/c4dcf83a2745d6c0a7582d2a6f19e0679e16cb21
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode, claude-opus-5-5
---
 pkgs/by-name/gn/gnome-frog/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-frog/package.nix b/pkgs/by-name/gn/gnome-frog/package.nix
index 091f2e09b944..3ec0ef9257dc 100644
--- a/pkgs/by-name/gn/gnome-frog/package.nix
+++ b/pkgs/by-name/gn/gnome-frog/package.nix
@@ -22,7 +22,15 @@
   gst_all_1,
 }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
+let
+  pythonPackages = python3Packages.overrideScope (
+    final: prev: {
+      # Necessary until posthog works with mcp 2.x
+      mcp = final.mcp_1;
+    }
+  );
+in
+pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "gnome-frog";
   version = "1.6.0";
 
@@ -68,7 +76,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gst_all_1.gstreamer
   ];
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = with pythonPackages; [
     loguru
     nanoid
     posthog
