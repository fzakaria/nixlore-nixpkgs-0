From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.blackjax: skip failing test
Date: Tue, 22 Jul 2025 22:49:24 +0000
Message-ID: <427588.patch.c2bead39eecc@nixpkgs.nixlore.dev>
In-Reply-To: <427588@nixpkgs.nixlore.dev>
References: <427588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427588/commits/c2bead39eecc15f8cc6f6159f0ed9e8e2967e769
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blackjax-devs/blackjax/issues/795
---
 pkgs/development/python-modules/blackjax/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index 1a0b0da52e03..e10d406aed7f 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -75,10 +75,12 @@ buildPythonPackage rec {
     "test_nuts__without_device"
     "test_nuts__without_jit"
     "test_smc_waste_free__with_jit"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+
     # Numerical test (AssertionError)
+    # First report, when the failure was only happening on aarch64-linux:
     # https://github.com/blackjax-devs/blackjax/issues/668
+    # Second report, when the test started happening on x86_64-linux too after Jax was updated to 0.7.0
+    # https://github.com/blackjax-devs/blackjax/issues/795
     "test_chees_adaptation"
   ];
 
