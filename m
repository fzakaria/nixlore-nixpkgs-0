From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doxx: use system zstd
Date: Mon, 09 Nov 2026 14:19:28 +0000
Message-ID: <585496.patch.419051463b8e@nixpkgs.nixlore.dev>
In-Reply-To: <585496@nixpkgs.nixlore.dev>
References: <585496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585496/commits/419051463b8e893826670d7845b323195df6128b
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also:
- https://github.com/NixOS/nixpkgs/issues/570944
- https://github.com/NixOS/nixpkgs/pull/537108
---
 pkgs/by-name/do/doxx/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
index 40e881e64933..b19ed6100b0b 100644
--- a/pkgs/by-name/do/doxx/package.nix
+++ b/pkgs/by-name/do/doxx/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -19,6 +21,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-Eix63WAxOdK4//WBDfAdqMrtHCM1VSepSy841hCndeI=";
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ zstd ];
+
   # https://github.com/bgreenwell/doxx/issues/65
   checkFlags = [ "--skip=terminal_image::tests::test_renderer_creation" ];
 
