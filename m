From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: add passthru.withCheck derivation running tests
Date: Mon, 17 Aug 2026 11:05:52 +0000
Message-ID: <553621.patch.8081f28b8173@nixpkgs.nixlore.dev>
In-Reply-To: <553621@nixpkgs.nixlore.dev>
References: <553621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553621/commits/8081f28b81732d5cd48103739fab78a0dbc29a0e
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a passthru.withCheck derivation that runs a subset of the gcc testsuite.
The selected subset is the one identified as "most important" by the gcc developers (compile.exp execute.exp dg.exp old-deja.exp).
---
 .../compilers/gcc/common/builder.nix          | 37 +++++++++++++++++++
 pkgs/development/compilers/gcc/default.nix    |  2 +
 2 files changed, 39 insertions(+)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index e1e8a96ea8a3..523ffacecb52 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -4,6 +4,7 @@
   enableMultilib,
   targetConfig,
   hostIsTarget,
+  dejagnu,
 }:
 
 let
@@ -21,6 +22,42 @@ originalAttrs:
   // {
     passthru = (originalAttrs.passthru or { }) // {
       inherit forceLibgccToBuildCrtStuff;
+
+      tests.withCheck = finalAttrs.finalPackage.overrideAttrs {
+        doCheck = true;
+
+        nativeCheckInputs = [
+          dejagnu
+        ];
+
+        checkPhase = ''
+          runHook preCheck
+
+          glibcLib=${lib.getLib stdenv.cc.libc}/lib
+
+          mkdir -p boards
+          cat > boards/unix.exp <<EOF
+              load_generic_config "unix"
+              set_board_info cflags  "-B$glibcLib"
+              set_board_info ldflags "-Wl,-rpath,$glibcLib"
+          EOF
+
+          export DEJAGNU="$PWD/site.exp"
+          cat > site.exp <<EOF
+              lappend boards_dir "$PWD/boards"
+          EOF
+
+          make -j$NIX_BUILD_CORES check-gcc \
+              RUNTESTFLAGS="compile.exp execute.exp dg.exp old-deja.exp --target_board=unix -v"
+
+          # make is not returning a non-zero exit code when tests fail, so we have to check the output ourselves
+          if grep -E '^(FAIL|XPASS|UNRESOLVED|ERROR):' gcc/testsuite/*/*.sum; then
+              exit 1
+          fi
+
+          runHook postCheck
+        '';
+      };
     };
     preUnpack = ''
       oldOpts="$(shopt -po nounset)" || true
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 3012bccba8d7..8d77455fa138 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -61,6 +61,7 @@
   apple-sdk_14,
   apple-sdk_15,
   darwin,
+  dejagnu,
 }:
 
 let
@@ -138,6 +139,7 @@ let
       cargo
       withoutTargetLibc
       darwin
+      dejagnu
       disableBootstrap
       disableGdbPlugin
       enableDefaultPie
