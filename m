From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: support cross-compilation of Rust build.rs script
Date: Tue, 02 Jun 2026 00:48:37 +0000
Message-ID: <526944.patch.7e25cb7d0c78@nixpkgs.nixlore.dev>
In-Reply-To: <526944@nixpkgs.nixlore.dev>
References: <526944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526944/commits/7e25cb7d0c78837e990580a07a15f61f7eab1f06
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v2.54.0 of Git added a `build.rs` script that runs on the host during build.
See https://github.com/git/git/commit/3bb0b0afaba588c04982103534afa2aae922f5bf.

When cross-compiling, the host compiler is required to execute build.rs.
This commit adds `depsBuildBuild` with `stdenv.cc` to provide the host compiler
during cross-compilation.

Fixes #523378.
---
 pkgs/by-name/gi/git/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 072fe282a3e3..c0099d4c9e56 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -173,6 +173,8 @@ stdenv.mkDerivation (finalAttrs: {
                      "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.cargoShortTarget}/"
   '';
 
+  depsBuildBuild = lib.optionals rustSupport [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
     deterministic-host-uname
     gettext
