From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: run tests in parallel
Date: Mon, 26 Oct 2026 04:22:33 +0000
Message-ID: <579076.patch.6f86969c4512@nixpkgs.nixlore.dev>
In-Reply-To: <579076@nixpkgs.nixlore.dev>
References: <579076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579076/commits/6f86969c45122747fc702ab3c64d2d350668afe3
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
---
 pkgs/development/libraries/openssl/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index ee4d53735b0a..402ecd4e31c6 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -261,8 +261,11 @@ let
       enableParallelBuilding = true;
 
       doCheck = true;
+      checkFlags = [ "VERBOSE_FAILURE_PROGRESS=1" ];
+      checkTarget = "test"; # avoids setup.sh setting VERBOSE=y
       preCheck = ''
         patchShebangs util
+        export HARNESS_JOBS=''${enableParallelChecking:+$NIX_BUILD_CORES}
       '';
 
       __darwinAllowLocalNetworking = true;
