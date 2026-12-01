From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openssl: run tests in parallel
Date: Tue, 01 Dec 2026 16:33:48 +0000
Message-ID: <596169.patch.a3e08c557e47@nixpkgs.nixlore.dev>
In-Reply-To: <596169@nixpkgs.nixlore.dev>
References: <596169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596169/commits/a3e08c557e478cc1487044a0e8c150402da8a9d8
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/openssl/openssl/blob/a752594ed84476fbb516b0f43e15de513dcd4a14/test/README.md.
openssl has supported running the test suite in parallel for some time,
but we did not utilize this since it did not align with our standard
mechanisms (make -jN). this led to the test suite being *extremely*
serial and painful to run. by setting `HARNESS_JOBS`, we can actually
use parallelism here.

there is some workarounding we have to do here, as openssl does not
support parallel tests with `VERBOSE` set. when guessing make targets,
`pkgs/stdenv/generic/setup.sh` sets `VERBOSE=y`, so to avoid this, we
manually specify the `checkTarget` and use `VERBOSE_FAILURE_PROGRESS`
as our logging option.

(cherry picked from commit 6f86969c45122747fc702ab3c64d2d350668afe3)
---
 pkgs/development/libraries/openssl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 7786719157f0..1394e0caabfd 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -277,8 +277,11 @@ let
       enableParallelBuilding = true;
 
       doCheck = true;
+      checkFlags = [ "VERBOSE_FAILURE_PROGRESS=1" ];
+      checkTarget = "test"; # avoids setup.sh setting VERBOSE=y
       preCheck = ''
         patchShebangs util
+        export HARNESS_JOBS=''${enableParallelChecking:+$NIX_BUILD_CORES}
       '';
 
       __darwinAllowLocalNetworking = true;
