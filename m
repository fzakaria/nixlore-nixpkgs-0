From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: support cross-compilation of Rust build.rs script
Date: Tue, 02 Jun 2026 01:02:57 +0000
Message-ID: <526949.patch.0ad3d6f1e721@nixpkgs.nixlore.dev>
In-Reply-To: <526949@nixpkgs.nixlore.dev>
References: <526949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526949/commits/0ad3d6f1e7210f9ebf12fef428492e0c07de1121
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git v2.54.0 added a `build.rs` script that runs on the host during build.
See https://github.com/git/git/commit/3bb0b0afaba588c04982103534afa2aae922f5bf.

When cross-compiling, the host compiler is required to execute build.rs.
This commit adds `depsBuildBuild` with `stdenv.cc` to provide the host compiler
during cross-compilation.

Fixes #523378.
---
 pkgs/by-name/gi/git/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 072fe282a3e3..8f9352156aaf 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -173,6 +173,12 @@ stdenv.mkDerivation (finalAttrs: {
                      "RUST_TARGET_DIR = target/${stdenv.hostPlatform.rust.cargoShortTarget}/"
   '';
 
+  # Git v2.54 introduced a build.rs script that requires compilation and
+  # execution on the build platform. In a cross-environment build->host is not
+  # sufficient as the host does not match the build platform, thus build->build
+  # is required.
+  depsBuildBuild = lib.optionals rustSupport [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
     deterministic-host-uname
     gettext
