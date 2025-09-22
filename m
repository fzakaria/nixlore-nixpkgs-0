From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] haskellPackages.serialport: explain why we skip the test suite
Date: Mon, 22 Sep 2025 00:58:00 +0000
Message-ID: <445108.patch.fd445063559f@nixpkgs.nixlore.dev>
In-Reply-To: <445108@nixpkgs.nixlore.dev>
References: <445108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445108/commits/fd445063559fe7ebe6e11d2050af8030a530d5aa
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 pkgs/development/haskell-modules/configuration-nix.nix    | 4 ++++
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 6610e0601ee9..9f296b21b9d0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -841,9 +841,6 @@ with haskellLib;
   # Upstream notified by e-mail.
   permutation = dontCheck super.permutation;
 
-  # https://github.com/jputcu/serialport/issues/25
-  serialport = dontCheck super.serialport;
-
   # Test suite depends on source code being available
   simple-affine-space = dontCheck super.simple-affine-space;
 
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 16573cbe5051..d7591a3b53cc 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -286,6 +286,10 @@ builtins.intersectAttrs super {
     }))
   ];
 
+  # Test suite requires access to an actual serial port
+  # https://github.com/jputcu/serialport/issues/25 krank:ignore-line
+  serialport = dontCheck super.serialport;
+
   # Provides a library and an executable (pretty-derivation)
   nix-derivation = enableSeparateBinOutput super.nix-derivation;
 
