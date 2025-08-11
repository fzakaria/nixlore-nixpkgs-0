From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] espflash: don't build xtask
Date: Mon, 11 Aug 2025 14:24:14 +0000
Message-ID: <432824.patch.c00b7b002bdd@nixpkgs.nixlore.dev>
In-Reply-To: <432824@nixpkgs.nixlore.dev>
References: <432824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432824/commits/c00b7b002bdd868ab3c0071a22f14d468ee647e4
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xtask is a development-only pattern/tool and should not be built or installed.
See https://github.com/matklad/cargo-xtask
---
 pkgs/by-name/es/espflash/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/es/espflash/package.nix b/pkgs/by-name/es/espflash/package.nix
index ca9bfbdbff6b..048d2bc06b72 100644
--- a/pkgs/by-name/es/espflash/package.nix
+++ b/pkgs/by-name/es/espflash/package.nix
@@ -32,6 +32,11 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-dLX5FC5A3+Dr3Dex+YEAnDgNNOQYd2JgGujXWpnSNUo=";
 
+  cargoBuildFlags = [
+    "--exclude xtask"
+    "--workspace"
+  ];
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd espflash \
       --bash <($out/bin/espflash completions bash) \
