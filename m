From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: drop unused libgcrypt dependency
Date: Tue, 15 Sep 2026 22:58:16 +0000
Message-ID: <563733.patch.78643f203e77@nixpkgs.nixlore.dev>
In-Reply-To: <563733@nixpkgs.nixlore.dev>
References: <563733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563733/commits/78643f203e77c1c93cd7355b5b0b8e2f0edafb48
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was removed back in July 2020 with https://github.com/tpm2-software/tpm2-tss/commit/ebfe77b41e677de6cd808e3155fe43d606951143.
diffoscoping the outputs yields no differences besides self-references
in store paths.
---
 pkgs/development/libraries/tpm2-tss/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index e910c11533bd..874c339b626d 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -10,7 +10,6 @@
   openssl,
   json_c,
   curl,
-  libgcrypt,
   cmocka,
   uthash,
   swtpm,
@@ -58,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     json_c
     curl
-    libgcrypt
     uthash
     libuuid
     libtpms
