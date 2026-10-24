From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autodock-vina: add versionCheckHook, enable __structuredAttrs and strictDeps
Date: Sat, 24 Oct 2026 10:06:50 +0000
Message-ID: <578249.patch.be9b4cc2c1a5@nixpkgs.nixlore.dev>
In-Reply-To: <578249@nixpkgs.nixlore.dev>
References: <578249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578249/commits/be9b4cc2c1a5f4ca9375b922c9894d59c7b3165c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/au/autodock-vina/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/au/autodock-vina/package.nix b/pkgs/by-name/au/autodock-vina/package.nix
index e7f564088ad3..fa0fdf149786 100644
--- a/pkgs/by-name/au/autodock-vina/package.nix
+++ b/pkgs/by-name/au/autodock-vina/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   boost186,
   glibc,
+  versionCheckHook,
 }:
 let
   boost' = boost186.override {
@@ -13,6 +14,8 @@ in
 stdenv.mkDerivation (finalAttrs: {
   pname = "autodock-vina";
   version = "1.2.7";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "ccsb-scripps";
@@ -46,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   passthru.boost = boost';
 
   meta = {
