From: "benaryorg" <binary@benary.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binwalk: dumpifs is unfree
Date: Fri, 11 Sep 2026 04:14:39 +0000
Message-ID: <562130.patch.5786706a3acd@nixpkgs.nixlore.dev>
In-Reply-To: <562130@nixpkgs.nixlore.dev>
References: <562130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562130/commits/5786706a3acd0b1f642f356d2711773b9640786e
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The license metadata of *dumpifs* has been set to *unfree* via 7762802708f34eb6291ca7ff0e4fa4f6e8449da0.
Gating the inclusion of the unfree package will allow *binwalk* to build properly on h.n.o as well as in setups which do not allow unfree packages.

Signed-off-by: benaryorg <binary@benary.org>
---
 pkgs/by-name/bi/binwalk/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/binwalk/package.nix b/pkgs/by-name/bi/binwalk/package.nix
index 03dce12fdf09..1458d85511b8 100644
--- a/pkgs/by-name/bi/binwalk/package.nix
+++ b/pkgs/by-name/bi/binwalk/package.nix
@@ -104,7 +104,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
           p7zip
           cabextract
           dmg2img
-          dumpifs
           jefferson
           vmlinux-to-elf
           lz4
@@ -119,7 +118,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
           unyaffs
           zstd
         ]
-        ++ lib.optionals enableUnfree [ unrar ]
+        ++ lib.optionals enableUnfree [
+          dumpifs
+          unrar
+        ]
       )
     }
   '';
