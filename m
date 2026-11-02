From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tranquil-pds: use system zstd
Date: Mon, 02 Nov 2026 20:12:58 +0000
Message-ID: <582391.patch.afea055f0552@nixpkgs.nixlore.dev>
In-Reply-To: <582391@nixpkgs.nixlore.dev>
References: <582391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582391/commits/afea055f0552962bc68689cedec8825567a4d79c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, incl. zstd. this fixes the
build on current staging-next.

https://hydra.nixos.org/build/351741968
---
 pkgs/by-name/tr/tranquil-pds/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tr/tranquil-pds/package.nix b/pkgs/by-name/tr/tranquil-pds/package.nix
index 19715eec70fd..e8ca60bea274 100644
--- a/pkgs/by-name/tr/tranquil-pds/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
+  zstd,
   protobuf,
   nixosTests,
 }:
@@ -29,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
   ];
 
   # the tranquil test suite has shown itself virtually impossible to complete on most hardware thus stopping reviews.
