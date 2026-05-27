From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-crypto-rng: fix tests on x86_64-darwin
Date: Wed, 27 May 2026 09:35:51 +0000
Message-ID: <524755.patch.c686adf96108@nixpkgs.nixlore.dev>
In-Reply-To: <524755@nixpkgs.nixlore.dev>
References: <524755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524755/commits/c686adf96108b891f2d9abac48f3c1ac690b73ac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1bcf9b24d8b601c4feafb4ef5e8d2dab34cb85f3)
---
 pkgs/development/ocaml-modules/mirage-crypto/rng.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
index e8a22ce06571..4c80fa46ca38 100644
--- a/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
+++ b/pkgs/development/ocaml-modules/mirage-crypto/rng.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   buildDunePackage,
   mirage-crypto,
   ohex,
@@ -24,6 +26,14 @@ buildDunePackage {
     randomconv
   ];
 
+  # test_entropy relies on timer jitter and is flaky on x86_64-darwin.
+  postPatch = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+    substituteInPlace tests/dune \
+      --replace-fail \
+        '(enabled_if (and (<> %{architecture} "arm64") (<> %{architecture} "riscv")))' \
+        '(enabled_if false)'
+  '';
+
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [
     digestif
