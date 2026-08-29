From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tpm2-totp: add passthru.tests for NixOS tests
Date: Sat, 29 Aug 2026 13:57:23 +0000
Message-ID: <557700.patch.bced442bb2f7@nixpkgs.nixlore.dev>
In-Reply-To: <557700@nixpkgs.nixlore.dev>
References: <557700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557700/commits/bced442bb2f755bc114a8f99cef21f768220965b
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tp/tpm2-totp/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/tp/tpm2-totp/package.nix b/pkgs/by-name/tp/tpm2-totp/package.nix
index 854242c220ad..f73e108786e6 100644
--- a/pkgs/by-name/tp/tpm2-totp/package.nix
+++ b/pkgs/by-name/tp/tpm2-totp/package.nix
@@ -10,6 +10,7 @@
   withPlymouth ? false,
   plymouth,
   qrencode,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,6 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withPlymouth plymouth;
 
+  passthru.tests = {
+    inherit (nixosTests.tpm2-totp) cli;
+  }
+  // lib.optionalAttrs withPlymouth {
+    inherit (nixosTests.tpm2-totp) plymouth;
+  };
+
   meta = {
     description = "Attest the trustworthiness of a device against a human using time-based one-time passwords";
     homepage = "https://github.com/tpm2-software/tpm2-totp";
