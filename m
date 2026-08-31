From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.Test2Harness: Fix test flakiness on Darwin
Date: Mon, 31 Aug 2026 12:33:08 +0000
Message-ID: <558375.patch.52278a2d28d4@nixpkgs.nixlore.dev>
In-Reply-To: <558375@nixpkgs.nixlore.dev>
References: <558375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558375/commits/52278a2d28d4ba7fab392b345764d06d058b4ac2
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason when test suite is running in parallel some tests fail,
while it doesn't seem to be the case when they run serially. Turn off
parallelisation for Darwin.

Failure example: https://hydra.nixos.org/build/344050533/step/2/log
---
 pkgs/top-level/perl-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index c0cb0ffb63d0..07c3ae530694 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -33477,7 +33477,7 @@ with self;
     checkPhase = ''
       patchShebangs ./t ./scripts/yath
       export AUTOMATED_TESTING=1
-      ./scripts/yath test -j $NIX_BUILD_CORES
+      ./scripts/yath test -j ${if stdenv.hostPlatform.isDarwin then "1" else "$NIX_BUILD_CORES"}
     '';
 
     # The t/integration/preload.t test is broken on riscv64 & powerpc64
