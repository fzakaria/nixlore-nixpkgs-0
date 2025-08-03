From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazonka: 2.0-unstable-2025-01-23 -> 2.0-unstable-2025-04-16
Date: Sun, 03 Aug 2025 10:09:05 +0000
Message-ID: <430586.patch.64faf25cf94d@nixpkgs.nixlore.dev>
In-Reply-To: <430586@nixpkgs.nixlore.dev>
References: <430586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430586/commits/64faf25cf94def5f9afd58ab2a5d280b55649987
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
index ba9260a0bee8..473eb5adcf18 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3248,13 +3248,13 @@ with haskellLib;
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
