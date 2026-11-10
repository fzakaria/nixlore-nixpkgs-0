From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bmm: Add missing sqlite dependency
Date: Tue, 10 Nov 2026 12:10:21 +0000
Message-ID: <586060.patch.b49e9efe83b3@nixpkgs.nixlore.dev>
In-Reply-To: <586060@nixpkgs.nixlore.dev>
References: <586060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586060/commits/b49e9efe83b3c2e19affe557bc705eddb32df23c
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570940
---
 pkgs/by-name/bm/bmm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/bm/bmm/package.nix b/pkgs/by-name/bm/bmm/package.nix
index 24d8cd7e1ac6..17632ca66424 100644
--- a/pkgs/by-name/bm/bmm/package.nix
+++ b/pkgs/by-name/bm/bmm/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  sqlite,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-AOGNMFAr32WZnyw5nNQa6svLpSc3UQonZ7RjZ5zap1I=";
 
+  buildInputs = [
+    sqlite
+  ];
+
   doInstallCheck = true;
 
   passthru.updateScript = nix-update-script { };
