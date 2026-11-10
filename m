From: "bumbledbees" <sam@bombus.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-outdated: add missing buildInputs
Date: Tue, 10 Nov 2026 19:51:36 +0000
Message-ID: <586345.patch.93ed0dd76101@nixpkgs.nixlore.dev>
In-Reply-To: <586345@nixpkgs.nixlore.dev>
References: <586345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586345/commits/93ed0dd761012d2acf580fa0c0c5416c24d58e7c
X-GitHub-Login: bumbledbees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo-outdated can fail at the end of the build stage if it can't link
against libgit2 / sqlite. this commit adds those packages to
buildInputs.
---
 pkgs/by-name/ca/cargo-outdated/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-outdated/package.nix b/pkgs/by-name/ca/cargo-outdated/package.nix
index ca8402031ac1..132f400e6f31 100644
--- a/pkgs/by-name/ca/cargo-outdated/package.nix
+++ b/pkgs/by-name/ca/cargo-outdated/package.nix
@@ -3,7 +3,9 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  libgit2,
   openssl,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-outdated";
@@ -20,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [ libgit2 openssl sqlite ];
 
   meta = {
     description = "Cargo subcommand for displaying when Rust dependencies are out of date";
