From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gleam: fix linux build by skipping network test
Date: Mon, 08 Jun 2026 16:09:33 +0000
Message-ID: <529582.patch.a19724374a5c@nixpkgs.nixlore.dev>
In-Reply-To: <529582@nixpkgs.nixlore.dev>
References: <529582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529582/commits/a19724374a5cf33bb20cb2f7ca6d3333949a70b5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also removed openssl which hasn't been needed since v1.1

(cherry picked from commit d74ffb2d2d4a68c64641bcf1c0716925c241d507)
---
 pkgs/by-name/gl/gleam/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index 58580ef85722..928c7f2613e3 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -2,10 +2,10 @@
   lib,
   stdenv,
   rustPlatform,
+
   fetchFromGitHub,
   git,
   pkg-config,
-  openssl,
   erlang,
   nodejs,
   bun,
@@ -33,8 +33,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     erlang
   ];
 
-  buildInputs = [ openssl ];
-
   nativeCheckInputs = [
     # used by several tests
     git
@@ -48,8 +46,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   checkFlags = [
-    # Makes a network request
+    # These tests make network requests
     "--skip=tests::echo::echo_dict"
+    "--skip=tests::escript_success_with_dependency"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
     # Snapshot tests fail because a warning is shown on stdout
