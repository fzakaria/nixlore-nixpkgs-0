From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghost-complete: fix darwin build
Date: Sun, 15 Nov 2026 11:39:04 +0000
Message-ID: <588560.patch.d1b648590816@nixpkgs.nixlore.dev>
In-Reply-To: <588560@nixpkgs.nixlore.dev>
References: <588560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588560/commits/d1b64859081626b3fcc8818d05b95856a7f234a2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gh/ghost-complete/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gh/ghost-complete/package.nix b/pkgs/by-name/gh/ghost-complete/package.nix
index 5b845d9fb6c0..993ae1440e44 100644
--- a/pkgs/by-name/gh/ghost-complete/package.nix
+++ b/pkgs/by-name/gh/ghost-complete/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
   nix-update-script,
   versionCheckHook,
 }:
@@ -29,6 +31,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-l1Gp9FVtrGhzobM2Wdq110y1W7V6PNsQsJLBJ3sgOEs=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   cargoBuildFlags = [ "--package=ghost-complete" ];
 
   # Integration tests in crates/ghost-complete/tests/smoke.rs spawn a real
