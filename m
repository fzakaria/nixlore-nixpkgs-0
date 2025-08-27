From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] comma: Fix cross
Date: Wed, 27 Aug 2025 18:32:44 +0000
Message-ID: <437614.patch.78ee7afce24c@nixpkgs.nixlore.dev>
In-Reply-To: <437614@nixpkgs.nixlore.dev>
References: <437614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437614/commits/78ee7afce24c433af408124a3c29791ca98a891a
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/comma/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/comma/package.nix b/pkgs/by-name/co/comma/package.nix
index 779537f11180..0ea3e749541c 100644
--- a/pkgs/by-name/co/comma/package.nix
+++ b/pkgs/by-name/co/comma/package.nix
@@ -1,4 +1,5 @@
 {
+  stdenv,
   comma,
   fetchFromGitHub,
   installShellFiles,
@@ -8,6 +9,7 @@
   nix,
   rustPlatform,
   testers,
+  buildPackages,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -48,8 +50,9 @@ rustPlatform.buildRustPackage rec {
       "$out/share/comma/command-not-found.nu" \
       "$out/share/comma/command-not-found.fish" \
       --replace-fail "comma --ask" "$out/bin/comma --ask"
-
-    "$out/bin/comma" --mangen > comma.1
+  ''
+  + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+    ${stdenv.hostPlatform.emulator buildPackages} "$out/bin/comma" --mangen > comma.1
     installManPage comma.1
   '';
 
