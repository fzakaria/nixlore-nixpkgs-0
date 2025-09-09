From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] packages-config.nix: remove redundant package sets
Date: Tue, 09 Sep 2025 12:17:21 +0000
Message-ID: <441448.patch.2d23d2b2acc8@nixpkgs.nixlore.dev>
In-Reply-To: <441448@nixpkgs.nixlore.dev>
References: <441448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441448/commits/2d23d2b2acc896f54f18ece3953195cbe5e5479f
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these package set where already recoursed into

(cherry picked from commit 52e38450f49c2739ef0a2c41f9b8ffc7f9d643cc)
---
 pkgs/top-level/packages-config.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index a30f233c32cd..9a40eb9daba6 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -11,19 +11,15 @@
     with super;
     lib.mapAttrs (_: set: recurseIntoAttrs set) {
       inherit (super)
-        agdaPackages
-        apacheHttpdPackages
         fusePackages
         gns3Packages
         haskellPackages
-        idrisPackages
         nodePackages
         nodePackages_latest
         platformioPackages
         rPackages
         roundcubePlugins
         sourceHanPackages
-        zabbix60
         ;
 
       # Make sure haskell.compiler is included, so alternative GHC versions show up,
