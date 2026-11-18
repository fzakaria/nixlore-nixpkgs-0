From: "Balasankar \"Balu\" C" <balasankar@gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby: make YJIT symbols independent of the build directory
Date: Wed, 18 Nov 2026 13:35:02 +0000
Message-ID: <589921.patch.1f44de484bd2@nixpkgs.nixlore.dev>
In-Reply-To: <589921@nixpkgs.nixlore.dev>
References: <589921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589921/commits/1f44de484bd2cca906a3dc6de08e08d4240176fa
X-GitHub-Login: balasankarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

YJIT builds with `-g -C lto=thin`. ThinLTO renames promoted local
symbols to `<name>.llvm.<hash>`, and the hash covers the absolute
source paths in the debug info. stdenv only strips debug info from
libruby, so these symbols stay in the output. Builds in different
directories then produce different libruby files.

The Linux sandbox always builds in /build, so Hydra does not see
this. Builds with `sandbox = false` and Darwin builds use a random
directory and are not reproducible.

Remap $NIX_BUILD_TOP the same way buildRustCrate does. Append to
NIX_RUSTFLAGS so the `--target` flag for cross builds stays.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/interpreters/ruby/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 303a42610b5e..c590fc0293ef 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -253,6 +253,14 @@ let
             export HOME=$TMPDIR
           '';
 
+          # YJIT builds with `-g -C lto=thin`. ThinLTO renames promoted local
+          # symbols to `<name>.llvm.<hash>`, and the hash covers the absolute
+          # source paths in the debug info. Without the remap, the symbols in
+          # libruby depend on the build directory.
+          preBuild = opString yjitSupport ''
+            export NIX_RUSTFLAGS+=" --remap-path-prefix=$NIX_BUILD_TOP=/"
+          '';
+
           # fails with "16993 tests, 2229489 assertions, 105 failures, 14 errors, 89 skips"
           # mostly TZ- and patch-related tests
           # TZ- failures are caused by nix sandboxing, I didn't investigate others
