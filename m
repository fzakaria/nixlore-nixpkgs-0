From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veryl: 0.20.1 -> 0.20.2
Date: Thu, 02 Jul 2026 15:47:23 +0000
Message-ID: <537852.patch.ffaebb3f5b21@nixpkgs.nixlore.dev>
In-Reply-To: <537852@nixpkgs.nixlore.dev>
References: <537852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537852/commits/ffaebb3f5b21ae225e3162875d6326dac61f2731
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/veryl-lang/veryl/compare/v0.20.1...v0.20.2

Changelog: https://github.com/veryl-lang/veryl/releases/tag/v0.20.2
---
 pkgs/by-name/ve/veryl/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/veryl/package.nix b/pkgs/by-name/ve/veryl/package.nix
index 10846811396c..06e364c2ba54 100644
--- a/pkgs/by-name/ve/veryl/package.nix
+++ b/pkgs/by-name/ve/veryl/package.nix
@@ -5,22 +5,24 @@
   pkg-config,
   installShellFiles,
   dbus,
+  writableTmpDirAsHomeHook,
+  git,
   stdenv,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "veryl";
-  version = "0.20.1";
+  version = "0.20.2";
 
   src = fetchFromGitHub {
     owner = "veryl-lang";
     repo = "veryl";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jY8CeuRjtRtyQl07ezl/PUILvMABFJn9Q6AH11C4M/0=";
+    hash = "sha256-ldibFrtU/lEL4a0QIhVKx8A0noZF2qyH9iExYNZedoU=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-j6lJlGqtQf/mRYKDUi3nttbPWfI7CyE1tlksGhrnrEM=";
+  cargoHash = "sha256-mpI3Eo5fkP66Ywr/anQ3ajPrVuuK6Ku7qJ/jpVPHE6Q=";
 
   nativeBuildInputs = [
     pkg-config
@@ -38,6 +40,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --zsh <($out/bin/veryl metadata --completion zsh)
   '';
 
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    git
+  ];
+
   checkFlags = [
     # takes over an hour
     "--skip=tests::progress"
