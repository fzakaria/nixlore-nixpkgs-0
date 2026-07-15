From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.stdenv: don't force outPath comparisons during evaluation
Date: Wed, 15 Jul 2026 17:17:23 +0000
Message-ID: <542301.patch.1f5591bbe27d@nixpkgs.nixlore.dev>
In-Reply-To: <542301@nixpkgs.nixlore.dev>
References: <542301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542301/commits/1f5591bbe27df8e8a7c274a7dc0cc5d86474b926
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merely evaluating package metadata (such as 'hello.name') for
aarch64-darwin wrote 352 .drv files to the store, because the final
no-op bootstrap stage asserted

  assert prevStage.libiconv == prevStage.darwin.libiconv;

Nix implements this comparison by computing both outPaths, which calls
derivationStrict and writes the .drv closure of the bootstrap to the
store. Since the stage assertions run on every evaluation of the
Nixpkgs top level, this happened for any metadata-only evaluation.

This is the Darwin counterpart of the cc-wrapper fix in
https://github.com/NixOS/nixpkgs/pull/539613. Unlike cc-wrapper, the
comparison can't be deferred into a derivation attribute: the invariant
is about the final package set, which doesn't exist yet at any point
during the bootstrap. Move it to tests.top-level.darwinLibiconvAlias
instead, which CI forces on every eval of the tests attrset.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/stdenv/darwin/default.nix  |  4 ++--
 pkgs/test/top-level/default.nix | 16 ++++++++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index b19cdcc54de2..fa3e57b9a170 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1177,8 +1177,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     assert isFromNixpkgs prevStage.binutils-unwrapped.src;
     assert isBuiltByNixpkgsCompiler prevStage.curl;
 
-    # libiconv should be an alias for darwin.libiconv
-    assert prevStage.libiconv == prevStage.darwin.libiconv;
+    # `libiconv == darwin.libiconv` is checked in
+    # `tests.top-level.darwinLibiconvAlias` instead of being asserted here
 
     {
       inherit (prevStage) config overlays stdenv;
diff --git a/pkgs/test/top-level/default.nix b/pkgs/test/top-level/default.nix
index 7d21549c9107..13bf771fbc1f 100644
--- a/pkgs/test/top-level/default.nix
+++ b/pkgs/test/top-level/default.nix
@@ -65,6 +65,22 @@ lib.recurseIntoAttrs {
     assert lib.all (p: p.stdenv.buildPlatform != p.stdenv.hostPlatform) pkgsCross;
     pkgs.emptyFile;
 
+  # libiconv should be an alias for darwin.libiconv. This used to be an
+  # assertion in the darwin stdenv bootstrap, but comparing two derivations
+  # forces their outPaths, which would write the .drv closure of the
+  # bootstrap to the store on every evaluation of the Nixpkgs top level
+  # (see https://github.com/NixOS/nixpkgs/pull/539613).
+  darwinLibiconvAlias =
+    let
+      pkgsDarwin = nixpkgsFun {
+        localSystem = {
+          system = "aarch64-darwin";
+        };
+      };
+    in
+    assert pkgsDarwin.libiconv == pkgsDarwin.darwin.libiconv;
+    pkgs.emptyFile;
+
   # appendOverlays must preserve splicing so that cross-compilation
   # works in NixOS modules (which go through appendOverlays via nixpkgs.nix).
   appendOverlaysPreservesSplicing =
