From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] command-code: feat skipUpdates
Date: Mon, 03 Aug 2026 11:24:47 +0000
Message-ID: <548781.patch.31e6b38e2d34@nixpkgs.nixlore.dev>
In-Reply-To: <548781@nixpkgs.nixlore.dev>
References: <548781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548781/commits/31e6b38e2d340289e93d97c97d42279e33a9644d
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/command-code/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/co/command-code/package.nix b/pkgs/by-name/co/command-code/package.nix
index bf51a81e7a7a..c3da67e5c360 100644
--- a/pkgs/by-name/co/command-code/package.nix
+++ b/pkgs/by-name/co/command-code/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchzip,
+  skipUpdates ? true,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "command-code";
@@ -24,6 +25,12 @@ buildNpmPackage (finalAttrs: {
 
   dontNpmBuild = true;
 
+  makeWrapperArgs = lib.optionals skipUpdates [
+    "--set-default"
+    "COMMANDCODE_SKIP_UPDATES"
+    "1"
+  ];
+
   passthru.updateScript = ./update.sh;
 
   meta = {
