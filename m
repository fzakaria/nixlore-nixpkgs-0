From: "David Soria Parra" <dsp@experimentalworks.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] atuin: add postPatch to relax rust-version requirement
Date: Sun, 02 Nov 2025 06:50:18 +0000
Message-ID: <457720.patch.56ca34373157@nixpkgs.nixlore.dev>
In-Reply-To: <457720@nixpkgs.nixlore.dev>
References: <457720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457720/commits/56ca343731572d3aa820b6113b51e05faa2d2221
X-GitHub-Login: dsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

atuin 18.10.0 requires rust 1.90, but nixpkgs currently has 1.89.
Patch Cargo.toml to allow building with rust 1.89.
---
 pkgs/by-name/at/atuin/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 1f2af6f18dce..5b7baf810135 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -21,6 +21,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-67ffivZVCly1GWA3fJ9mT8nGv2EGd6eCthbaIu/IW3M=";
 
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail 'rust-version = "1.90"' 'rust-version = "1.89"'
+  '';
+
   # atuin's default features include 'check-updates', which do not make sense
   # for distribution builds. List all other default features.
   buildNoDefaultFeatures = true;
