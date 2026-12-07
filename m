From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mockoon: add updateScript
Date: Mon, 07 Dec 2026 18:38:15 +0000
Message-ID: <598877.patch.65cd52a0b664@nixpkgs.nixlore.dev>
In-Reply-To: <598877@nixpkgs.nixlore.dev>
References: <598877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598877/commits/65cd52a0b664cc92a79a4ac14a8a79948f0a2dbc
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mo/mockoon/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index 652a6414b1d3..341415b08f1d 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -2,6 +2,7 @@
   lib,
   appimageTools,
   fetchurl,
+  nix-update-script,
 }:
 
 appimageTools.wrapType2 (finalAttrs: {
@@ -20,6 +21,13 @@ appimageTools.wrapType2 (finalAttrs: {
       --replace-fail 'Exec=AppRun' 'Exec=${finalAttrs.pname}'
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Easiest and quickest way to run mock APIs locally";
     longDescription = ''
