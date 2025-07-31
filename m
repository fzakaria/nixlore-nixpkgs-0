From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] amazonka: 2.0-unstable-2025-01-23 -> 2.0-unstable-2025-04-16
Date: Thu, 31 Jul 2025 10:48:25 +0000
Message-ID: <429810.patch.03df99eabc0b@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810/commits/03df99eabc0b2d444d35e927d806dd6ed2571fd7
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the most conservative update to include the containers >= 0.7
change which we need. From the commit messages in between, changes
seemed harmless:
https://github.com/brendanhay/amazonka/compare/f3a7fca02fdbb...7645bd335f0089
---
 pkgs/development/haskell-modules/configuration-common.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2b45e13c7f42..8b28c5d8f005 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3240,13 +3240,13 @@ with haskellLib;
     amazonkaSrc = pkgs.fetchFromGitHub {
       owner = "brendanhay";
       repo = "amazonka";
-      rev = "f3a7fca02fdbb832cc348e991983b1465225d50c";
-      sha256 = "sha256-u+R+4WeCd16X8H2dkDHzD3nOLsvsTB0lLNUsbRT23aE=";
+      rev = "7645bd335f008912b9e5257486f622b674de7afa";
+      sha256 = "sha256-ObamDnJdcLA2BlX9iGIxkaknUeL3Po3madKO4JA/em0=";
     };
     setAmazonkaSourceRoot =
       dir: drv:
       (overrideSrc {
-        version = "2.0";
+        version = "2.0-unstable-2025-04-16";
         src = amazonkaSrc + "/${dir}";
       })
         drv;
