From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.matrix: skip ps-based pty tests on darwin
Date: Sat, 21 Nov 2026 13:01:26 +0000
Message-ID: <591285.patch.2127d70b251c@nixpkgs.nixlore.dev>
In-Reply-To: <591285@nixpkgs.nixlore.dev>
References: <591285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591285/commits/2127d70b251c3bbe8562d633eb5c8ea679cfa43e
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/ocaml-modules/mosaic/matrix.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/ocaml-modules/mosaic/matrix.nix b/pkgs/development/ocaml-modules/mosaic/matrix.nix
index ec0485fe6000..286416381e12 100644
--- a/pkgs/development/ocaml-modules/mosaic/matrix.nix
+++ b/pkgs/development/ocaml-modules/mosaic/matrix.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   buildDunePackage,
   mosaic,
   ppx_windtrap,
@@ -12,6 +14,15 @@ buildDunePackage {
 
   minimalOCamlVersion = "5.4";
 
+  # These tests read the process state with ps(1) on macOS, but the ps from
+  # adv_cmds is not entitled to read the CPU time of other processes
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    sed -i \
+      -e '/test "SIGTSTP stops the job" test_sigtstp_stops_the_job;/d' \
+      -e '/test "continued in the background, it stops again"/{N;d;}' \
+      packages/matrix/test/test_runtime_pty.ml
+  '';
+
   checkInputs = [
     ppx_windtrap
     thumper
