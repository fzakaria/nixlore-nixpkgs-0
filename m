From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxidezap: 0-unstable-2026-11-01 -> 0-unstable-2026-11-16
Date: Tue, 17 Nov 2026 12:09:33 +0000
Message-ID: <589488.patch.49f52bfb56d9@nixpkgs.nixlore.dev>
In-Reply-To: <589488@nixpkgs.nixlore.dev>
References: <589488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589488/commits/49f52bfb56d94b57e0a18a93812aaa3ba8b64bcd
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/oxidezap/client/compare/ad9f63c5f3d262a5d7677d78c55d2d7d90197c34...075bcd4d08be58db6612b6429df0dde405c0c478
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ox/oxidezap/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ox/oxidezap/package.nix b/pkgs/by-name/ox/oxidezap/package.nix
index 567abca6d226..4b7ec8bde8f9 100644
--- a/pkgs/by-name/ox/oxidezap/package.nix
+++ b/pkgs/by-name/ox/oxidezap/package.nix
@@ -27,19 +27,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxidezap";
-  version = "0-unstable-2026-11-01";
+  version = "0-unstable-2026-11-16";
 
   __structuredAttrs = true;
 
-  # The following revision raises the minimum Rust version to 1.99.1.
   src = fetchFromGitHub {
     owner = "oxidezap";
     repo = "client";
-    rev = "ad9f63c5f3d262a5d7677d78c55d2d7d90197c34";
-    hash = "sha256-hYeFWi5qa9h4ni8e7fuc6I9IGgl4t3ES7pUIOT/uA2o=";
+    rev = "075bcd4d08be58db6612b6429df0dde405c0c478";
+    hash = "sha256-/NHRVS9aK6Ad7KYnAKF9HIjaU54i+cN0Ip39z3UiC+4=";
   };
 
-  cargoHash = "sha256-68zpLVhfXwaxy0t+gHs606+fLX1Exml3IBOecMytS6o=";
+  cargoHash = "sha256-QznXAPrVqXw7dlSn2ApjV3qbXfQYqurxmP3iKBiUt88=";
 
   nativeBuildInputs = [
     pkg-config
@@ -65,6 +64,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   postPatch = ''
+    # The native workspace still builds with the Rust version in Nixpkgs.
+    substituteInPlace Cargo.toml \
+      --replace-fail 'rust-version = "1.100.0"' 'rust-version = "1.99.1"'
+
     # Use the Nixpkgs linker and system SQLite configuration.
     rm .cargo/config.toml
 
