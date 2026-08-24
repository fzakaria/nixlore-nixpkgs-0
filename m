From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] songrec: add nix-update-script
Date: Mon, 24 Aug 2026 13:45:19 +0000
Message-ID: <556073.patch.1d8e0259b998@nixpkgs.nixlore.dev>
In-Reply-To: <556073@nixpkgs.nixlore.dev>
References: <556073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556073/commits/1d8e0259b998d7d03dd38881502cd40d9e686dfd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 08c00dc4e1883e8370bd727e43bb691d19bff1d7)
---
 pkgs/by-name/so/songrec/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/so/songrec/package.nix b/pkgs/by-name/so/songrec/package.nix
index 58d96dcd3220..98ff53d6dc14 100644
--- a/pkgs/by-name/so/songrec/package.nix
+++ b/pkgs/by-name/so/songrec/package.nix
@@ -13,6 +13,7 @@
   glib,
   libpulseaudio,
   versionCheckHook,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -56,6 +57,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Open-source Shazam client for Linux, written in Rust";
     homepage = "https://github.com/marin-m/SongRec";
