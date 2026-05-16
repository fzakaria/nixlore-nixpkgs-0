From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-ledger: fix tests on darwin
Date: Sat, 16 May 2026 16:15:15 +0000
Message-ID: <520999.patch.72631b97e109@nixpkgs.nixlore.dev>
In-Reply-To: <520999@nixpkgs.nixlore.dev>
References: <520999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520999/commits/72631b97e109f1d028eb6aaf5f1256c5303539da
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rage (used in tests) panics on locale detection in the Nix sandbox
without a valid LANG set.
---
 pkgs/by-name/ag/age-plugin-ledger/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ag/age-plugin-ledger/package.nix b/pkgs/by-name/ag/age-plugin-ledger/package.nix
index 57a2f6178934..e85448204524 100644
--- a/pkgs/by-name/ag/age-plugin-ledger/package.nix
+++ b/pkgs/by-name/ag/age-plugin-ledger/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
@@ -30,6 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  # rage (used in tests) panics on locale detection in the Nix sandbox without
+  # a valid LANG set.
+  preCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export LANG=en_US.UTF-8
+  '';
+
   nativeCheckInputs = [
     rage
   ];
