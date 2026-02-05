From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vampire: add nix-update-script
Date: Thu, 05 Feb 2026 13:46:26 +0000
Message-ID: <487238.patch.03613923463a@nixpkgs.nixlore.dev>
In-Reply-To: <487238@nixpkgs.nixlore.dev>
References: <487238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487238/commits/03613923463aae5be24cd58a3d9cfe45771f0e27
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vampire/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/va/vampire/package.nix b/pkgs/by-name/va/vampire/package.nix
index 89224bc491b6..f0324e379638 100644
--- a/pkgs/by-name/va/vampire/package.nix
+++ b/pkgs/by-name/va/vampire/package.nix
@@ -13,6 +13,7 @@
       hash = "sha256-Bv7+0J7ilJNFM5feYJqDpYsOjj7h7t1Bx/4OIar43EI=";
     };
   },
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "vampire";
@@ -39,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     rm -rf z3
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://vprover.github.io/";
     description = "Vampire Theorem Prover";
