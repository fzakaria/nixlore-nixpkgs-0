From: "Mike Shaver" <shaver@off.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nym: use system zstd and sqlite
Date: Wed, 11 Nov 2026 15:21:54 +0000
Message-ID: <586768.patch.e74961f8c7c6@nixpkgs.nixlore.dev>
In-Reply-To: <586768@nixpkgs.nixlore.dev>
References: <586768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586768/commits/e74961f8c7c6ddcfca99b5688aa2e91f9448e6a3
X-GitHub-Login: shaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix for tracking bugs #570940 and #570944
Also cleaned up unused `darwin` and `stdenv` refs
---
 pkgs/by-name/ny/nym/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ny/nym/package.nix b/pkgs/by-name/ny/nym/package.nix
index 04758306f4d2..f38a0c28a13e 100644
--- a/pkgs/by-name/ny/nym/package.nix
+++ b/pkgs/by-name/ny/nym/package.nix
@@ -1,14 +1,14 @@
 {
-  stdenv,
   lib,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
   openssl,
-  darwin,
   gitUpdater,
   rustc,
   fetchurl,
+  zstd,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -47,6 +47,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
+    zstd
+    sqlite
   ];
 
   checkType = "debug";
