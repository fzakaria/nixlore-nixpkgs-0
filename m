From: "Patrizio Bekerle" <patrizio@bekerle.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes-tui: fix build with system SQLite
Date: Mon, 09 Nov 2026 10:26:29 +0000
Message-ID: <585368.patch.126c97c72d85@nixpkgs.nixlore.dev>
In-Reply-To: <585368@nixpkgs.nixlore.dev>
References: <585368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585368/commits/126c97c72d85401d16fac346b301a4a741bf8d80
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add pkg-config and SQLite for libsqlite3-sys when the Rust build hooks disable vendoring.

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 pkgs/by-name/qo/qownnotes-tui/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/qo/qownnotes-tui/package.nix b/pkgs/by-name/qo/qownnotes-tui/package.nix
index f8f71a68e2f8..fe5fb43c0e94 100644
--- a/pkgs/by-name/qo/qownnotes-tui/package.nix
+++ b/pkgs/by-name/qo/qownnotes-tui/package.nix
@@ -4,6 +4,8 @@
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
+  pkg-config,
+  sqlite,
   nix-update-script,
   versionCheckHook,
 }:
@@ -23,7 +25,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-vj5U24bH8BxGvgTpHjZMldTzQA/8ZqJQBbsaCbFVLuE=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [ sqlite ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd qownnotes-tui \
