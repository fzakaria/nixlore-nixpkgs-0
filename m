From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snphost: add versionCheckHook
Date: Tue, 22 Jul 2025 11:23:15 +0000
Message-ID: <427424.patch.fd06da6803a3@nixpkgs.nixlore.dev>
In-Reply-To: <427424@nixpkgs.nixlore.dev>
References: <427424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427424/commits/fd06da6803a3bacff1d0f8cae986b4d7b9596e4c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/sn/snphost/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sn/snphost/package.nix b/pkgs/by-name/sn/snphost/package.nix
index 092ca8b83c16..2163c17feec9 100644
--- a/pkgs/by-name/sn/snphost/package.nix
+++ b/pkgs/by-name/sn/snphost/package.nix
@@ -10,6 +10,7 @@
   nix-update-script,
   findutils,
   installShellFiles,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -47,6 +48,9 @@ rustPlatform.buildRustPackage rec {
     installManPage $(find target/x86_64-unknown-linux-gnu/release/build -name "snphost.1")
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
