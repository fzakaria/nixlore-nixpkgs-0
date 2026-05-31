From: "Philip White" <philip@0xfff.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] rustic: switch fuse to fuse3
Date: Sun, 31 May 2026 19:16:46 +0000
Message-ID: <526464.patch.ba4c5b312cf3@nixpkgs.nixlore.dev>
In-Reply-To: <526464@nixpkgs.nixlore.dev>
References: <526464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526464/commits/ba4c5b312cf36bbedb1549a306489a4419022f17
X-GitHub-Login: lukas-sgx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This addresses issue #526161.

Tested on Linux x86_64 with `rustic mount` command, which is the one that
uses fuse.
---
 pkgs/by-name/ru/rustic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rustic/package.nix b/pkgs/by-name/ru/rustic/package.nix
index 2e269f7751ba..d53b777873b5 100644
--- a/pkgs/by-name/ru/rustic/package.nix
+++ b/pkgs/by-name/ru/rustic/package.nix
@@ -6,7 +6,7 @@
   installShellFiles,
   nix-update-script,
   tzdata,
-  fuse,
+  fuse3,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ fuse ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ fuse3 ];
 
   nativeCheckInputs = [ tzdata ];
 
