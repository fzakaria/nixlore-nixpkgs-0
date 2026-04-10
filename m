From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildUBOOT: allow overriding defconfig with extraConfig
Date: Fri, 10 Apr 2026 15:55:31 +0000
Message-ID: <508662.patch.6b9aa88d0788@nixpkgs.nixlore.dev>
In-Reply-To: <508662@nixpkgs.nixlore.dev>
References: <508662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508662/commits/6b9aa88d07882069ca345ef970b3e12b43dc426d
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 00d3e68107a3..8e9fea5fd20c 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -118,9 +118,9 @@ let
         configurePhase = ''
           runHook preConfigure
 
-          make -j$NIX_BUILD_CORES ${defconfig}
+          printf "%s" "$extraConfig" >> configs/${defconfig}
 
-          printf "%s" "$extraConfig" >> .config
+          make -j$NIX_BUILD_CORES ${defconfig}
 
           runHook postConfigure
         '';
