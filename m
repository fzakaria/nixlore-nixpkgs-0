From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xyce: run tests in parallel
Date: Sun, 29 Nov 2026 07:57:29 +0000
Message-ID: <594936.patch.78a262bb1ade@nixpkgs.nixlore.dev>
In-Reply-To: <594936@nixpkgs.nixlore.dev>
References: <594936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594936/commits/78a262bb1adee08578108ae16db485468d795789
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is often a holdout in nixos-unstable rebuilds, so speed it up a bunch.

Very rough wall times on 7950X3D (checkPhase only):
- before - 10m39s
- after - 1m24s

The rest of the build takes roughly 3 minutes, combined, so we cut test times
by about 8x, and total build times by about 3x.

(cherry picked from commit 10d1d7bff3effcea8eba46a5dbf14566541f48fa)
---
 pkgs/by-name/xy/xyce/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
index b3008b48cdca..fe3e46d9b630 100644
--- a/pkgs/by-name/xy/xyce/package.nix
+++ b/pkgs/by-name/xy/xyce/package.nix
@@ -155,7 +155,8 @@ stdenv.mkDerivation rec {
     # This test makes Xyce access /sys/class/net when run with MPI
     ${lib.optionalString withMPI "echo \"CommandLine/command_line.cir\" >> $EXCLUDE_TESTS_FILE"}
 
-    $TEST_ROOT/TestScripts/run_xyce_regression \
+    $TEST_ROOT/TestScripts/run_xyce_regressionMP \
+      --numproc=$NIX_BUILD_CORES \
       --output="$(pwd)/Xyce_Test" \
       --xyce_test="''${TEST_ROOT}" \
       --taglist="$($TEST_ROOT/TestScripts/suggestXyceTagList.sh "$XYCE_BINARY" | sed -E -e 's/TAGLIST=([^ ]+).*/\1/' -e '2,$d')" \
