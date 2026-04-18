From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] libiconvReal: make default on Darwin
Date: Sat, 18 Apr 2026 03:32:22 +0000
Message-ID: <511070.patch.d44e270d0177@nixpkgs.nixlore.dev>
In-Reply-To: <511070@nixpkgs.nixlore.dev>
References: <511070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511070/commits/d44e270d0177b8c337e0158b4b2bc355879d1d19
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin libiconv tries to be compatible with GNU libiconv, but it’s
not. Recent versions of Autoconf and gnulib include checks for issues in
Darwin’s libiconv implementation, which has effectively turned
`autoreconfHook` into `autoBreakDarwinHook` due to failing to link
libiconv. Instead of continuing to work around it, make GNU libiconv the
default. With the UTF-8-MAC patch, it should be a drop-in replacement.
---
 pkgs/stdenv/darwin/default.nix  | 11 ++++-------
 pkgs/top-level/all-packages.nix |  2 --
 2 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 385a315f9c87..683a6a021879 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -277,6 +277,7 @@ let
   sdkPackages = prevStage: {
     inherit (prevStage)
       bashNonInteractive
+      libiconvReal
       libpng
       libxml2
       libxo
@@ -291,7 +292,6 @@ let
       Csu
       adv_cmds
       copyfile
-      libiconv
       libresolv
       libsbuf
       libutil
@@ -557,9 +557,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         # Use this stage’s CF to build CMake. It’s required but can’t be included in the stdenv.
         cmake = self.cmakeMinimal;
 
-        # Use libiconvReal with gettext to break an infinite recursion.
-        gettext = super.gettext.override { libiconv = super.libiconvReal; };
-
         # Disable grep’s tests for now due to impure locale updates in
         # macOS 15.4 breaking them in the bootstrap.
         gnugrep = super.gnugrep.overrideAttrs { doCheck = false; };
@@ -1050,6 +1047,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               ld64.lib
               ld64.out
               libffi.out
+              libiconv.out
               libxml2.out
               ncurses.dev
               ncurses.man
@@ -1076,7 +1074,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             binutils
             binutils.bintools
             libcxx
-            libiconv.out
             libresolv.out
             libsbuf.out
             libSystem
@@ -1192,8 +1189,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     assert isFromNixpkgs prevStage.binutils-unwrapped.src;
     assert isBuiltByNixpkgsCompiler prevStage.curl;
 
-    # libiconv should be an alias for darwin.libiconv
-    assert prevStage.libiconv == prevStage.darwin.libiconv;
+    # libiconv should be an alias for libiconvReal
+    assert prevStage.libiconv == prevStage.libiconvReal;
 
     {
       inherit (prevStage) config overlays stdenv;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f665b697f38b..7e87acae874c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6674,8 +6674,6 @@ with pkgs;
       ]
     then
       libcIconv pkgs.libc
-    else if stdenv.hostPlatform.isDarwin then
-      darwin.libiconv
     else
       libiconvReal;
 
