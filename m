From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] systemd-lsp: 2026.01.06 -> 2026.08.03
Date: Thu, 17 Sep 2026 18:22:52 +0000
Message-ID: <564307.patch.4eff7fb47f18@nixpkgs.nixlore.dev>
In-Reply-To: <564307@nixpkgs.nixlore.dev>
References: <564307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564307/commits/4eff7fb47f18182c335621dab0c3d4e3a3e0d8e6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JFryy/systemd-lsp/compare/v2026.01.06...v2026.08.03

Release:
* https://github.com/JFryy/systemd-lsp/releases/tag/v2026.08.03
* https://github.com/JFryy/systemd-lsp/releases/tag/v2026.04.21
* https://github.com/JFryy/systemd-lsp/releases/tag/v2026.01.17

checkPhase fails due to changes in v2026.01.17
---
 pkgs/by-name/sy/systemd-lsp/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/systemd-lsp/package.nix b/pkgs/by-name/sy/systemd-lsp/package.nix
index 1a2c38d50e37..9be9900f7114 100644
--- a/pkgs/by-name/sy/systemd-lsp/package.nix
+++ b/pkgs/by-name/sy/systemd-lsp/package.nix
@@ -3,20 +3,27 @@
   fetchFromGitHub,
   nix-update-script,
   rustPlatform,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "systemd-lsp";
-  version = "2026.01.06";
+  version = "2026.08.03";
 
   src = fetchFromGitHub {
     owner = "JFryy";
     repo = "systemd-lsp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wTqbktVaGUk3/cJ3oH1GXvddqVKJQe09sRiyaU+cqCg=";
+    hash = "sha256-yMUUtcSpXn02zbxcljbkzT02DUEJPQBwCopmDxbTmR4=";
   };
 
-  cargoHash = "sha256-2+0+VeHEsUyTivDU7FQbm44RZe0t0hsVHNN2fplDlRI=";
+  postPatch = ''
+    substituteInPlace tests/cli_tests.rs \
+      --replace-fail 'target/release' \
+                     "target/${stdenv.hostPlatform.rust.cargoShortTarget}/$cargoBuildType"
+  '';
+
+  cargoHash = "sha256-2+JTKSzreTmdUiv++WaG8kVV2hXDn6qeY9Cp7n51MP4=";
 
   passthru.updateScript = nix-update-script { };
 
