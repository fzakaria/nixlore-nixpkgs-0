From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: mark as broken on darwin (last successful Hydra build 2024)
Date: Mon, 14 Sep 2026 21:29:51 +0000
Message-ID: <563346.patch.7757ec195adf@nixpkgs.nixlore.dev>
In-Reply-To: <563346@nixpkgs.nixlore.dev>
References: <563346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563346/commits/7757ec195adf98ccebbc06b1b270253490d33bae
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-risczero/package.nix                  | 3 +++
 pkgs/by-name/ca/cargo-ui/package.nix                        | 2 ++
 pkgs/by-name/cl/clfft/package.nix                           | 2 ++
 pkgs/by-name/di/dico/package.nix                            | 2 ++
 pkgs/by-name/gi/git-chain/package.nix                       | 3 +++
 pkgs/by-name/gi/git-together/package.nix                    | 3 +++
 pkgs/by-name/ha/handlr-regex/package.nix                    | 2 ++
 pkgs/by-name/le/lean/package.nix                            | 2 ++
 pkgs/by-name/li/liblbfgs/package.nix                        | 4 +++-
 pkgs/by-name/lo/loki/package.nix                            | 2 ++
 pkgs/by-name/mo/moosefs/package.nix                         | 2 ++
 pkgs/by-name/mu/mucommander/package.nix                     | 2 ++
 pkgs/by-name/os/osrm-backend/package.nix                    | 2 ++
 pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix    | 3 +++
 pkgs/by-name/pr/protoc-gen-js/package.nix                   | 2 ++
 pkgs/by-name/qu/quaternion/package.nix                      | 2 ++
 pkgs/by-name/re/recoll/package.nix                          | 6 ++++--
 pkgs/by-name/ro/rosie/package.nix                           | 2 ++
 pkgs/by-name/rv/rvvm/package.nix                            | 2 ++
 pkgs/by-name/sg/sgfutils/package.nix                        | 2 ++
 pkgs/by-name/te/teos-watchtower-plugin/package.nix          | 3 +++
 pkgs/by-name/tr/transmission-rss/package.nix                | 3 +++
 pkgs/by-name/vg/vgm2x/package.nix                           | 2 ++
 pkgs/by-name/xs/xsnow/package.nix                           | 2 ++
 pkgs/by-name/ze/zee/package.nix                             | 3 +++
 pkgs/development/misc/msp430/mspds/default.nix              | 2 ++
 .../security/ghidra/extensions/gnudisassembler/default.nix  | 2 ++
 27 files changed, 64 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-risczero/package.nix b/pkgs/by-name/ca/cargo-risczero/package.nix
index 96ba444423d6..6b815bf4f579 100644
--- a/pkgs/by-name/ca/cargo-risczero/package.nix
+++ b/pkgs/by-name/ca/cargo-risczero/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   openssl,
   nix-update-script,
+  stdenv, # for meta.broken
 }:
 let
   # That is from cargoDeps/risc0-circuit-recursion/build.rs
@@ -44,6 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Cargo extension to help create, manage, and test RISC Zero projects";
     mainProgram = "cargo-risczero";
     homepage = "https://risczero.com";
diff --git a/pkgs/by-name/ca/cargo-ui/package.nix b/pkgs/by-name/ca/cargo-ui/package.nix
index c39fc868fd0a..0189818ba82d 100644
--- a/pkgs/by-name/ca/cargo-ui/package.nix
+++ b/pkgs/by-name/ca/cargo-ui/package.nix
@@ -61,6 +61,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "GUI for Cargo";
     mainProgram = "cargo-ui";
     homepage = "https://github.com/slint-ui/cargo-ui";
diff --git a/pkgs/by-name/cl/clfft/package.nix b/pkgs/by-name/cl/clfft/package.nix
index df0b9f0fd36d..4a8904872c56 100644
--- a/pkgs/by-name/cl/clfft/package.nix
+++ b/pkgs/by-name/cl/clfft/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   env.CXXFLAGS = "-std=c++98";
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Library containing FFT functions written in OpenCL";
     longDescription = ''
       clFFT is a software library containing FFT functions written in OpenCL.
diff --git a/pkgs/by-name/di/dico/package.nix b/pkgs/by-name/di/dico/package.nix
index 6032f5892120..2de8c334e7b2 100644
--- a/pkgs/by-name/di/dico/package.nix
+++ b/pkgs/by-name/di/dico/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Flexible dictionary server and client implementing RFC 2229";
     homepage = "https://www.gnu.org/software/dico/";
     license = lib.licenses.gpl3Plus;
diff --git a/pkgs/by-name/gi/git-chain/package.nix b/pkgs/by-name/gi/git-chain/package.nix
index 1162c5794346..41faff0a2aa4 100644
--- a/pkgs/by-name/gi/git-chain/package.nix
+++ b/pkgs/by-name/gi/git-chain/package.nix
@@ -6,6 +6,7 @@
   openssl,
   git,
   nix-update-script,
+  stdenv, # for meta.broken
 }:
 
 rustPlatform.buildRustPackage {
@@ -30,6 +31,8 @@ rustPlatform.buildRustPackage {
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Tool for rebasing a chain of local git branches";
     homepage = "https://github.com/dashed/git-chain";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/gi/git-together/package.nix b/pkgs/by-name/gi/git-together/package.nix
index 4c7ffd68a8a9..f5707f6ea1c8 100644
--- a/pkgs/by-name/gi/git-together/package.nix
+++ b/pkgs/by-name/gi/git-together/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   openssl,
   pkg-config,
+  stdenv, # for meta.broken
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -25,6 +26,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-5LKKjHzIlXw0bUmF7GDCVW0cptCxohq6CNPIrMZKorM=";
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     changelog = "https://github.com/kejadlen/git-together/releases/tag/v${finalAttrs.version}";
     description = "Better commit attribution while pairing without messing with your git workflow";
     homepage = "https://github.com/kejadlen/git-together";
diff --git a/pkgs/by-name/ha/handlr-regex/package.nix b/pkgs/by-name/ha/handlr-regex/package.nix
index 5437382a2ccd..f186bd15b8d9 100644
--- a/pkgs/by-name/ha/handlr-regex/package.nix
+++ b/pkgs/by-name/ha/handlr-regex/package.nix
@@ -45,6 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Fork of handlr with support for regex";
     homepage = "https://github.com/Anomalocaridid/handlr-regex";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/le/lean/package.nix b/pkgs/by-name/le/lean/package.nix
index e71f25725990..7311994456a5 100644
--- a/pkgs/by-name/le/lean/package.nix
+++ b/pkgs/by-name/le/lean/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Automatic and interactive theorem prover";
     homepage = "https://leanprover.github.io/";
     changelog = "https://github.com/leanprover-community/lean/blob/v${version}/doc/changes.md";
diff --git a/pkgs/by-name/li/liblbfgs/package.nix b/pkgs/by-name/li/liblbfgs/package.nix
index d4c1a065d958..2acd91f99b9d 100644
--- a/pkgs/by-name/li/liblbfgs/package.nix
+++ b/pkgs/by-name/li/liblbfgs/package.nix
@@ -14,7 +14,9 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    # last successful hydra build on darwin was in 2024
+    broken =
+      (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) || stdenv.hostPlatform.isDarwin;
     description = "Library of Limited-memory Broyden-Fletcher-Goldfarb-Shanno (L-BFGS)";
     homepage = "http://www.chokkan.org/software/liblbfgs/";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/lo/loki/package.nix b/pkgs/by-name/lo/loki/package.nix
index 54bf660d9e2f..349217f6bfcd 100644
--- a/pkgs/by-name/lo/loki/package.nix
+++ b/pkgs/by-name/lo/loki/package.nix
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "C++ library of designs, containing flexible implementations of common design patterns and idioms";
     homepage = "https://loki-lib.sourceforge.net";
     license = lib.licenses.mit;
diff --git a/pkgs/by-name/mo/moosefs/package.nix b/pkgs/by-name/mo/moosefs/package.nix
index f7744c5edc44..710e0626ad00 100644
--- a/pkgs/by-name/mo/moosefs/package.nix
+++ b/pkgs/by-name/mo/moosefs/package.nix
@@ -58,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://moosefs.com";
     description = "Open Source, Petabyte, Fault-Tolerant, Highly Performing, Scalable Network Distributed File System";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/mu/mucommander/package.nix b/pkgs/by-name/mu/mucommander/package.nix
index 80dd3c7eae5e..71995d53328d 100644
--- a/pkgs/by-name/mu/mucommander/package.nix
+++ b/pkgs/by-name/mu/mucommander/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://www.mucommander.com/";
     description = "Cross-platform file manager";
     license = lib.licenses.gpl3;
diff --git a/pkgs/by-name/os/osrm-backend/package.nix b/pkgs/by-name/os/osrm-backend/package.nix
index 9e7282fe669c..d7ec50185862 100644
--- a/pkgs/by-name/os/osrm-backend/package.nix
+++ b/pkgs/by-name/os/osrm-backend/package.nix
@@ -59,6 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://project-osrm.org/";
     description = "Open Source Routing Machine computes shortest paths in a graph. It was designed to run well with map data from the Openstreetmap Project";
     changelog = "https://github.com/Project-OSRM/osrm-backend/releases/tag/${finalAttrs.src.tag}";
diff --git a/pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix b/pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix
index bb6186dcbeab..b12ee91cf660 100644
--- a/pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-mikrotik-exporter/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nixosTests,
+  stdenv, # for meta.broken
 }:
 
 buildGoModule rec {
@@ -23,6 +24,8 @@ buildGoModule rec {
   passthru.tests = { inherit (nixosTests.prometheus-exporters) mikrotik; };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     inherit (src.meta) homepage;
     description = "Prometheus MikroTik device(s) exporter";
     mainProgram = "mikrotik-exporter";
diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index 5d16360767f7..b61a7a74cc8e 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -58,6 +58,8 @@ buildBazelPackage' rec {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Protobuf plugin for generating JavaScript code";
     mainProgram = "protoc-gen-js";
     homepage = "https://github.com/protocolbuffers/protobuf-javascript";
diff --git a/pkgs/by-name/qu/quaternion/package.nix b/pkgs/by-name/qu/quaternion/package.nix
index 209c96528916..ecdfc67023a2 100644
--- a/pkgs/by-name/qu/quaternion/package.nix
+++ b/pkgs/by-name/qu/quaternion/package.nix
@@ -51,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
       '';
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Cross-platform desktop IM client for the Matrix protocol";
     mainProgram = "quaternion";
     homepage = "https://matrix.org/ecosystem/clients/quaternion/";
diff --git a/pkgs/by-name/re/recoll/package.nix b/pkgs/by-name/re/recoll/package.nix
index f90707fa4b4d..cdffbfe18ee5 100644
--- a/pkgs/by-name/re/recoll/package.nix
+++ b/pkgs/by-name/re/recoll/package.nix
@@ -209,8 +209,10 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       jcumming
     ];
-
+    # last successful hydra build on darwin was in 2024
     # `Makefile.am` assumes the ability to run the hostPlatform's python binary at build time
-    broken = withPython && (with stdenv; !buildPlatform.canExecute hostPlatform);
+    broken =
+      stdenv.hostPlatform.isDarwin
+      || (withPython && !stdenv.buildPlatform.canExecute stdenv.hostPlatform);
   };
 }
diff --git a/pkgs/by-name/ro/rosie/package.nix b/pkgs/by-name/ro/rosie/package.nix
index 0c59aa6f755d..987c9c44baf4 100644
--- a/pkgs/by-name/ro/rosie/package.nix
+++ b/pkgs/by-name/ro/rosie/package.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://rosie-lang.org";
     description = "Tools for searching using parsing expression grammars";
     mainProgram = "rosie";
diff --git a/pkgs/by-name/rv/rvvm/package.nix b/pkgs/by-name/rv/rvvm/package.nix
index bcc11a05f076..4f953720e1fd 100644
--- a/pkgs/by-name/rv/rvvm/package.nix
+++ b/pkgs/by-name/rv/rvvm/package.nix
@@ -57,6 +57,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (!enableSDL && !enableX11) "USE_FB=0";
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://github.com/LekKit/RVVM";
     description = "RISC-V Virtual Machine";
     license = with lib.licenses; [
diff --git a/pkgs/by-name/sg/sgfutils/package.nix b/pkgs/by-name/sg/sgfutils/package.nix
index 138de47b1987..12a1a25d0ad0 100644
--- a/pkgs/by-name/sg/sgfutils/package.nix
+++ b/pkgs/by-name/sg/sgfutils/package.nix
@@ -43,6 +43,8 @@ stdenv.mkDerivation {
       --set-default FONTCONFIG_FILE ${makeFontsConf { fontDirectories = [ ]; }}
   '';
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://homepages.cwi.nl/~aeb/go/sgfutils/html/sgfutils.html";
     description = "Command line utilities that help working with SGF files";
     longDescription = ''
diff --git a/pkgs/by-name/te/teos-watchtower-plugin/package.nix b/pkgs/by-name/te/teos-watchtower-plugin/package.nix
index 3da03f5357b4..5bfc810f7b16 100644
--- a/pkgs/by-name/te/teos-watchtower-plugin/package.nix
+++ b/pkgs/by-name/te/teos-watchtower-plugin/package.nix
@@ -6,6 +6,7 @@
   protobuf,
   rustfmt,
   openssl,
+  stdenv, # for meta.broken
 }:
 
 rustPlatform.buildRustPackage {
@@ -29,6 +30,8 @@ rustPlatform.buildRustPackage {
   __darwinAllowLocalNetworking = true;
 
   meta = teos.meta // {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Lightning watchtower plugin for clightning";
     mainProgram = "watchtower-client";
   };
diff --git a/pkgs/by-name/tr/transmission-rss/package.nix b/pkgs/by-name/tr/transmission-rss/package.nix
index a547bb976535..77eb892a2c52 100644
--- a/pkgs/by-name/tr/transmission-rss/package.nix
+++ b/pkgs/by-name/tr/transmission-rss/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  stdenv, # for meta.broken
 }:
 
 rustPlatform.buildRustPackage {
@@ -27,6 +28,8 @@ rustPlatform.buildRustPackage {
   env.OPENSSL_NO_VENDOR = 1;
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Add torrents to transmission based on RSS list";
     homepage = "https://github.com/herlon214/transmission-rss";
     maintainers = with lib.maintainers; [ icewind1991 ];
diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
index cae08d43f195..248ceaed33ba 100644
--- a/pkgs/by-name/vg/vgm2x/package.nix
+++ b/pkgs/by-name/vg/vgm2x/package.nix
@@ -52,6 +52,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "VGM file extraction tools";
     homepage = "https://github.com/vampirefrog/vgm2x";
     license = lib.licenses.gpl3Only;
diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index 6a6246af0c6c..6f7518c2eb67 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "X-windows application that will let it snow on the root, in between and on windows";
     mainProgram = "xsnow";
     homepage = "https://ratrabbit.nl/ratrabbit/xsnow/";
diff --git a/pkgs/by-name/ze/zee/package.nix b/pkgs/by-name/ze/zee/package.nix
index 8d9a9f0c382f..903e82a6fad9 100644
--- a/pkgs/by-name/ze/zee/package.nix
+++ b/pkgs/by-name/ze/zee/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  stdenv, # for meta.broken
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,6 +35,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.ZEE_DISABLE_GRAMMAR_BUILD = 1;
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Modern text editor for the terminal written in Rust";
     homepage = "https://github.com/zee-editor/zee";
     license = lib.licenses.mit;
diff --git a/pkgs/development/misc/msp430/mspds/default.nix b/pkgs/development/misc/msp430/mspds/default.nix
index 553fdec3fd96..e6630aa464d0 100644
--- a/pkgs/development/misc/msp430/mspds/default.nix
+++ b/pkgs/development/misc/msp430/mspds/default.nix
@@ -66,6 +66,8 @@ stdenv.mkDerivation {
   ++ lib.optional stdenv.hostPlatform.isLinux libusb1;
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "TI MSP430 FET debug driver";
     homepage = "https://www.ti.com/tool/MSPDS";
     license = lib.licenses.bsd3;
diff --git a/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix b/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix
index 3e6246f35865..b168f846812f 100644
--- a/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/gnudisassembler/default.nix
@@ -64,6 +64,8 @@ buildGhidraExtension {
   '';
 
   meta = {
+    # last successful hydra build on darwin was in 2024
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Leverage the binutils disassembler capabilities for various processors";
     homepage = "https://ghidra-sre.org/";
     downloadPage = "https://github.com/NationalSecurityAgency/ghidra/tree/master/GPL/GnuDisassembler";
