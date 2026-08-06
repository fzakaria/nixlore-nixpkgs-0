From: "Cassandra Comar" <cass@mountclare.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinnacle: pin libdisplay-info version for config
Date: Thu, 06 Aug 2026 13:06:49 +0000
Message-ID: <549870.patch.7c35011b1a7a@nixpkgs.nixlore.dev>
In-Reply-To: <549870@nixpkgs.nixlore.dev>
References: <549870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549870/commits/7c35011b1a7afb2c9ed2fef0e0cac4946d54dc21
X-GitHub-Login: cassandracomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the rust config builder also takes libdisplay-info and also needs to be
pinned back at v0.3.

example build failure:
https://nixbot.nix-community.org/repos/github/nix-community/home-manager/builds/571/logs/default.nixbot.x86_64-linux.test-chunk-22
---
 pkgs/by-name/pi/pinnacle/pinnacle-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pinnacle/pinnacle-config.nix b/pkgs/by-name/pi/pinnacle/pinnacle-config.nix
index e79180107fec..d4c21da7df4d 100644
--- a/pkgs/by-name/pi/pinnacle/pinnacle-config.nix
+++ b/pkgs/by-name/pi/pinnacle/pinnacle-config.nix
@@ -6,7 +6,7 @@
   libxkbcommon,
   libinput,
   lua5_4,
-  libdisplay-info,
+  libdisplay-info_0_3,
   libgbm,
   pinnacle-src,
 }:
@@ -29,7 +29,7 @@ rustPlatform.buildRustPackage (
       libxkbcommon
       libinput
       lua5_4
-      libdisplay-info
+      libdisplay-info_0_3
       libgbm
     ];
   }
