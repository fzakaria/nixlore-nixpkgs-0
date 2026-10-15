From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] release.nix: drop `darwin-tested`
Date: Thu, 15 Oct 2026 11:34:45 +0000
Message-ID: <574420.patch.eeff447d8eab@nixpkgs.nixlore.dev>
In-Reply-To: <574420@nixpkgs.nixlore.dev>
References: <574420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574420/commits/eeff447d8eab1bf4668ae5b50db21210158bd8cd
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are now using the same channel blockers for stable and unstable so we no longer have a need for `darwin-tested`

After 26.05 is no longer supported remove `darwin-tested` from:
- ci/eval/outpaths.nix
- maintainers/scripts/rebuild-amount.sh
---
 pkgs/top-level/release.nix | 54 --------------------------------------
 1 file changed, 54 deletions(-)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 17af0e9b09fe..17fd28c886f3 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -107,60 +107,6 @@ let
     manual = pkgs.nixpkgs-manual.override { inherit nixpkgs; };
     metrics = import ./metrics.nix { inherit pkgs nixpkgs; };
 
-    darwin-tested =
-      if supportDarwin then
-        pkgs.releaseTools.aggregate {
-          name = "nixpkgs-darwin-${jobs.tarball.version}";
-          meta.description = "Release-critical builds for the Nixpkgs darwin channel";
-          constituents = [
-            jobs.tarball
-            jobs.release-checks
-          ]
-          ++ optionals supportDarwin [
-            jobs.cabal2nix.aarch64-darwin
-            jobs.ghc.aarch64-darwin
-            jobs.git.aarch64-darwin
-            jobs.go.aarch64-darwin
-            jobs.mariadb.aarch64-darwin
-            jobs.nix.aarch64-darwin
-            jobs.nixpkgs-review.aarch64-darwin
-            jobs.nix-info.aarch64-darwin
-            jobs.nix-info-tested.aarch64-darwin
-            jobs.openssh.aarch64-darwin
-            jobs.openssl.aarch64-darwin
-            jobs.pandoc.aarch64-darwin
-            jobs.postgresql.aarch64-darwin
-            jobs.python3.aarch64-darwin
-            jobs.ruby.aarch64-darwin
-            jobs.rustc.aarch64-darwin
-            # blocking ofBorg CI 2020-02-28
-            # jobs.stack.aarch64-darwin
-            jobs.stdenv.aarch64-darwin
-            jobs.vim.aarch64-darwin
-            jobs.cachix.aarch64-darwin
-            jobs.darwin.linux-builder.aarch64-darwin
-
-            # UI apps
-            # jobs.firefox-unwrapped.aarch64-darwin
-            jobs.qt5.qtmultimedia.aarch64-darwin
-            jobs.inkscape.aarch64-darwin
-            jobs.emacs.aarch64-darwin
-            jobs.wireshark.aarch64-darwin
-
-            # Tests
-            /*
-              jobs.tests.cc-wrapper.default.aarch64-darwin
-              jobs.tests.cc-wrapper.llvmPackages.clang.aarch64-darwin
-              jobs.tests.cc-wrapper.llvmPackages.libcxx.aarch64-darwin
-              jobs.tests.stdenv-inputs.aarch64-darwin
-              jobs.tests.macOSSierraShared.aarch64-darwin
-              jobs.tests.stdenv.hooks.patch-shebangs.aarch64-darwin
-            */
-          ];
-        }
-      else
-        null;
-
     unstable = pkgs.releaseTools.aggregate {
       name = "nixpkgs-${jobs.tarball.version}";
       meta.description = "Release-critical builds for the Nixpkgs unstable channel";
