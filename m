From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fortitude: fix build with system libgit2
Date: Tue, 10 Nov 2026 15:05:50 +0000
Message-ID: <586170.patch.cec18925a2fb@nixpkgs.nixlore.dev>
In-Reply-To: <586170@nixpkgs.nixlore.dev>
References: <586170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586170/commits/cec18925a2fbc8e5ed32515a36c7e15455f5c0fc
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fortitude/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fo/fortitude/package.nix b/pkgs/by-name/fo/fortitude/package.nix
index 3bce35c9cba1..54d54ecae9b4 100644
--- a/pkgs/by-name/fo/fortitude/package.nix
+++ b/pkgs/by-name/fo/fortitude/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-GATbGxCiMsd36XX8EAORB928KbEhyISw60C16/AiBV4=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libgit2 ];
+
   meta = {
     description = "Fortran linter written in Rust inspired by Ruff";
     homepage = "https://fortitude.readthedocs.io/en/stable/";
