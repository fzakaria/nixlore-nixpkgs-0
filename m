From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] radicle-httpd: link nixos test
Date: Fri, 09 Jan 2026 10:05:51 +0000
Message-ID: <478349.patch.136d839b0356@nixpkgs.nixlore.dev>
In-Reply-To: <478349@nixpkgs.nixlore.dev>
References: <478349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478349/commits/136d839b03568b1585798db629fbd9d598b76fff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ae05fb90b11becb380cd614af9183bef33c40283)
---
 pkgs/by-name/ra/radicle-httpd/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index a3b1670ac501..490120aa2580 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -10,6 +10,7 @@
   stdenv,
   xdg-utils,
   versionCheckHook,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -66,7 +67,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
-  passthru.updateScript = ./update.sh;
+  passthru = {
+    tests = { inherit (nixosTests) radicle; };
+    updateScript = ./update.sh;
+  };
 
   meta = {
     description = "Radicle JSON HTTP API Daemon";
