From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] cgtcalc: remove obsolete Swift constructs
Date: Sun, 30 Aug 2026 03:43:34 +0000
Message-ID: <557896.patch.567d6acb6ae7@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/567d6acb6ae7125d05597223576b97fa260eda52
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new Swift packaging includes XCTest in the toolchain.
---
 pkgs/by-name/cg/cgtcalc/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/cg/cgtcalc/package.nix b/pkgs/by-name/cg/cgtcalc/package.nix
index c3720fb38c9e..89265525de1b 100644
--- a/pkgs/by-name/cg/cgtcalc/package.nix
+++ b/pkgs/by-name/cg/cgtcalc/package.nix
@@ -4,7 +4,6 @@
   nix-update-script,
   stdenv,
   swift,
-  swiftPackages,
   swiftpm,
   swiftpm2nix,
 }:
@@ -37,10 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  buildInputs = [
-    swiftPackages.XCTest
-  ];
-
   # libIndexStore.so: cannot open shared object file: No such file or directory
   # https://github.com/NixOS/nixpkgs/issues/379859
   doCheck = false;
