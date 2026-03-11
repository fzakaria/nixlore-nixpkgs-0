From: "Mark Guptill" <compguy284@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efibootmgr: fix setting boot order with orphaned entries
Date: Wed, 11 Mar 2026 01:45:00 +0000
Message-ID: <498696.patch.b2ccc8e78901@nixpkgs.nixlore.dev>
In-Reply-To: <498696@nixpkgs.nixlore.dev>
References: <498696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498696/commits/b2ccc8e7890162c7e45285842992cd4fba0d0213
X-GitHub-Login: compguy284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some firmware adds entries to BootOrder that don't have corresponding
Boot#### variables. This caused a fatal error when using -o to set the
boot order. Apply upstream patch to downgrade to a warning so users can
still manage the boot order in this case.

https://github.com/rhboot/efibootmgr/pull/228
---
 pkgs/by-name/ef/efibootmgr/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
index 0498a0e55489..c3aab0ec090a 100644
--- a/pkgs/by-name/ef/efibootmgr/package.nix
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -33,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/rhboot/efibootmgr/commit/3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e.diff?full_index=1";
       hash = "sha256-zXkmfW+BYv8jc/dibu0LEni06KyydVjfW/Lug0i+jUw=";
     })
+    (fetchpatch2 {
+      # https://github.com/rhboot/efibootmgr/pull/228
+      name = "efibootmgr_downgrade-missing-boot-entry-in-order-to-warning.patch";
+      url = "https://patch-diff.githubusercontent.com/raw/rhboot/efibootmgr/pull/228.diff?full_index=1";
+      hash = "sha256-7et0GuUNBx+hcQXi2sInosfx4tvrSrtRRrU38zBuflY=";
+    })
   ];
 
   nativeBuildInputs = [ pkg-config ];
