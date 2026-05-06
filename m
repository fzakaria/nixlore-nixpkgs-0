From: "Noah Hellman" <noah@hllmn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jotdown: add cli feature
Date: Wed, 06 May 2026 15:45:32 +0000
Message-ID: <517353.patch.957cb8c0e608@nixpkgs.nixlore.dev>
In-Reply-To: <517353@nixpkgs.nixlore.dev>
References: <517353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517353/commits/957cb8c0e6088176c9817af63ba2bdd1130a7c2c
X-GitHub-Login: hellux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

derivation is currently empty, cli feature is required to produce binary
since version 0.10:

    https://github.com/hellux/jotdown/releases/tag/0.10.0
---
 pkgs/by-name/jo/jotdown/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/jo/jotdown/package.nix b/pkgs/by-name/jo/jotdown/package.nix
index 1c17d0815e58..6ac1e06b8f86 100644
--- a/pkgs/by-name/jo/jotdown/package.nix
+++ b/pkgs/by-name/jo/jotdown/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -16,6 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   cargoHash = "sha256-yuzjyP1iy6pgUJev1dJPjU85A3W5n7G2B+Pa1R47KiQ=";
+  buildFeatures = [ "cli" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   meta = {
     description = "Minimal Djot CLI";
