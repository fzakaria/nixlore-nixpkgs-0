From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iscc: Fix running windows installers
Date: Sat, 19 Jul 2025 11:58:06 +0000
Message-ID: <426651.patch.904d77a90b20@nixpkgs.nixlore.dev>
In-Reply-To: <426651@nixpkgs.nixlore.dev>
References: <426651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426651/commits/904d77a90b207c22d3fac7fe1fadb0b4cb3a2aa9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix found by AleXoundOS

> I figured out what caused the problem! By default, mkDerivation uses strip operations for all binaries in $out/bin,
> what caused $out/bin/Setup.e32 file to become stripped and lose some crucial parts which must be copied to resulting installer executable.
> Adding dontStrip = 1 fixes the problem.

Co-authored-by: Alexander Tomokhov <alexoundos@gmail.com>
(cherry picked from commit fb0ddcb05df223b7e4f7c126e5a6d4d151f64cde)
---
 pkgs/by-name/is/iscc/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
index cc402d9cbd46..d64e2e159e58 100644
--- a/pkgs/by-name/is/iscc/package.nix
+++ b/pkgs/by-name/is/iscc/package.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  # Stripping causes `$out/bin/Setup.e32` to lose something important and causes the built windows installers to not run on windows "This app can't run on your PC".
+  # They worked in wine but not on real windows.
+  dontStrip = 1;
+
   meta = with lib; {
     description = "Compiler for Inno Setup, a tool for creating Windows installers";
     homepage = "https://jrsoftware.org/isinfo.php";
