From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] ripgrep-all: fix build
Date: Thu, 29 Oct 2026 06:10:28 +0000
Message-ID: <580394.patch.8c4d967a7505@nixpkgs.nixlore.dev>
In-Reply-To: <580394@nixpkgs.nixlore.dev>
References: <580394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580394/commits/8c4d967a7505c00a1ff5f5c270d19dd0fcb8c420
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #570940
---
 pkgs/by-name/ri/ripgrep-all/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ri/ripgrep-all/package.nix b/pkgs/by-name/ri/ripgrep-all/package.nix
index 75b7d7968344..8dc66100a3f7 100644
--- a/pkgs/by-name/ri/ripgrep-all/package.nix
+++ b/pkgs/by-name/ri/ripgrep-all/package.nix
@@ -9,6 +9,9 @@
   ripgrep,
   zip,
   fzf,
+  pkg-config,
+  zstd,
+  sqlite,
 }:
 
 let
@@ -37,9 +40,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # override debug=true set in Cargo.toml upstream
   env.RUSTFLAGS = "-C debuginfo=none";
 
+  buildInputs = [
+    zstd
+    sqlite
+  ];
+
   nativeBuildInputs = [
     makeWrapper
     poppler-utils
+    pkg-config
   ];
 
   nativeCheckInputs = path;
