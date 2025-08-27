From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixVersions: fix impurity trying to access the Nix daemon in libstore-tests
Date: Wed, 27 Aug 2025 17:10:28 +0000
Message-ID: <437584.patch.e1ff94f0921f@nixpkgs.nixlore.dev>
In-Reply-To: <437584@nixpkgs.nixlore.dev>
References: <437584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437584/commits/e1ff94f0921f808ef0a10503cbe1f93190a64557
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This failed on macOS:

  nix-store-tests-run> C++ exception with description "../nix_api_store.cc:33: nix_err_code(ctx) != NIX_OK, message: error: getting status of '/nix/var/nix/daemon-socket/socket': Operation not permitted" thrown in the test body.

(cherry picked from commit 778156072444fdd06812b89e86169bf45f2425df)
---
 .../nix/modular/src/libstore-tests/package.nix                   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
index c1ab5a95d536..47e3128ec1a2 100644
--- a/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/libstore-tests/package.nix
@@ -67,6 +67,7 @@ mkMesonExecutable (finalAttrs: {
           }
           (''
             export _NIX_TEST_UNIT_DATA=${data + "/src/libstore-tests/data"}
+            export NIX_REMOTE=$HOME/store
             ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage} \
               --gtest_filter=-${lib.concatStringsSep ":" finalAttrs.excludedTestPatterns}
             touch $out
