From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iocaine: use system zstd
Date: Tue, 03 Nov 2026 01:34:37 +0000
Message-ID: <582504.patch.ce86abd1b9f4@nixpkgs.nixlore.dev>
In-Reply-To: <582504@nixpkgs.nixlore.dev>
References: <582504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582504/commits/ce86abd1b9f4bd460bf9225353aabb37d9c3c84d
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including zstd. this fixes
the build on current staging-next.

https://hydra.nixos.org/build/351639397
---
 pkgs/by-name/io/iocaine/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/io/iocaine/package.nix b/pkgs/by-name/io/iocaine/package.nix
index 1f9837580d72..506a33ce60a8 100644
--- a/pkgs/by-name/io/iocaine/package.nix
+++ b/pkgs/by-name/io/iocaine/package.nix
@@ -2,10 +2,10 @@
   lib,
   fetchFromGitea,
   nftables,
+  zstd,
   nixosTests,
   pkg-config,
   rustPlatform,
-  ...
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "iocaine";
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     nftables
+    zstd
   ];
 
   passthru = {
