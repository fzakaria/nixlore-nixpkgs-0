From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zellijPlugins.workspace: fix build on darwin
Date: Fri, 21 Aug 2026 19:26:40 +0000
Message-ID: <555173.patch.30ffe0900a01@nixpkgs.nixlore.dev>
In-Reply-To: <555173@nixpkgs.nixlore.dev>
References: <555173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555173/commits/30ffe0900a011893bc037182902efcabb001d097
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/rust/workspace.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ze/zellij/plugins/rust/workspace.nix b/pkgs/by-name/ze/zellij/plugins/rust/workspace.nix
index bfce93c3da9d..42d4101a57ea 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/workspace.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/workspace.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  libiconv,
+  pkgsBuildBuild,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +20,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-EkPwtJ134yfzVDVXp4uXjzyhFetp6TC10DSePua/g1k=";
 
+  depsBuildBuild = lib.optionals stdenv.buildPlatform.isDarwin [
+    pkgsBuildBuild.stdenv.cc
+    libiconv
+  ];
+
   meta = {
     description = "Zellij plugin for applying layouts to current zellij session";
     homepage = "https://github.com/vdbulcke/zellij-workspace";
