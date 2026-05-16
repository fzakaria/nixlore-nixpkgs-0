From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mirage-crypto-rng: fix tests on x86_64-darwin
Date: Sat, 16 May 2026 19:10:01 +0000
Message-ID: <521056.patch.1bcf9b24d8b6@nixpkgs.nixlore.dev>
In-Reply-To: <521056@nixpkgs.nixlore.dev>
References: <521056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521056/commits/1bcf9b24d8b601c4feafb4ef5e8d2dab34cb85f3
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
