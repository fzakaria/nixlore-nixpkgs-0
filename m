From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] turingplus: add bootstrap test to `passthru.tests`
Date: Sat, 29 Aug 2026 18:08:49 +0000
Message-ID: <557764.patch.28235d10fbd3@nixpkgs.nixlore.dev>
In-Reply-To: <557764@nixpkgs.nixlore.dev>
References: <557764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557764/commits/28235d10fbd3022241b0697d7d5b3647fadbadf2
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a `passthru.tests` test to make sure that the Nix derivation
builds successfully when the Nix-built compiler itself is used as the
`bootstrap` input, rather than the upstream release binary.
---
 pkgs/by-name/tu/turingplus/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/tu/turingplus/package.nix b/pkgs/by-name/tu/turingplus/package.nix
index 5c3aa1e5f79e..8afbdda5e5f7 100644
--- a/pkgs/by-name/tu/turingplus/package.nix
+++ b/pkgs/by-name/tu/turingplus/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   callPackage,
   fetchFromGitHub,
+  turingplus,
   bootstrap ? callPackage ./bootstrap.nix { },
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -59,6 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # Try to compile Turing+ itself using the Nix-built version of the compiler.
+  # Note that `turingplus.override` has to be used since `finalPackage.override`
+  # does not exist
+  passthru.tests.bootstrap = turingplus.override {
+    bootstrap = finalAttrs.finalPackage;
+  };
+
   meta = {
     description = "Extended version of the Turing programming language with concurrency and systems programming features";
     mainProgram = "tpc";
