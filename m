From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-federation-tester: fix build
Date: Wed, 11 Nov 2026 09:55:52 +0000
Message-ID: <586655.patch.4455599556e7@nixpkgs.nixlore.dev>
In-Reply-To: <586655@nixpkgs.nixlore.dev>
References: <586655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586655/commits/4455599556e7deaae49305695abfab62073f7cb1
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #584347
Failing Hydra build: https://hydra.nixos.org/build/352534253
---
 pkgs/by-name/ru/rust-federation-tester/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ru/rust-federation-tester/package.nix b/pkgs/by-name/ru/rust-federation-tester/package.nix
index d3adc81b3748..0bed15d790e7 100644
--- a/pkgs/by-name/ru/rust-federation-tester/package.nix
+++ b/pkgs/by-name/ru/rust-federation-tester/package.nix
@@ -4,6 +4,7 @@
   lib,
   nixosTests,
   cacert,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -28,6 +29,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "migration"
   ];
 
+  buildInputs = [ sqlite ];
+
   nativeCheckInputs = [ cacert ];
 
   checkFlags = map (test: "--skip=${test}") [
