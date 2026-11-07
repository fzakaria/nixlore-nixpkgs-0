From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routinator: Fix routinator build
Date: Sat, 07 Nov 2026 13:25:57 +0000
Message-ID: <584486.patch.d0ce31617575@nixpkgs.nixlore.dev>
In-Reply-To: <584486@nixpkgs.nixlore.dev>
References: <584486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584486/commits/d0ce31617575d5b43d350155eed90bd664aee92a
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes a build issue with routinator on nixos-unstable-small
and master due to a missing dependency on aws-lc and pkg-config to find
it respectively.
---
 pkgs/by-name/ro/routinator/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ro/routinator/package.nix b/pkgs/by-name/ro/routinator/package.nix
index 6eaff0d8173e..12b0124015a2 100644
--- a/pkgs/by-name/ro/routinator/package.nix
+++ b/pkgs/by-name/ro/routinator/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   nixosTests,
+  pkg-config,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -18,6 +20,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-mlY9tFNTKf25VM4hJNegc1grxtZ/iJmlNmBd5SBellc=";
 
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ aws-lc ];
+
   meta = {
     description = "RPKI Validator written in Rust";
     homepage = "https://github.com/NLnetLabs/routinator";
