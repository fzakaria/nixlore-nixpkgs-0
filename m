From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins: eval and build
Date: Tue, 26 Aug 2025 17:18:45 +0000
Message-ID: <437196.patch.3b7e1637559a@nixpkgs.nixlore.dev>
In-Reply-To: <437196@nixpkgs.nixlore.dev>
References: <437196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437196/commits/3b7e1637559ad6fc4977aea459b1749db6cbf688
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 2 +-
 pkgs/top-level/packages-config.nix | 1 -
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6806540f7d95..68a804f1ea40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2330,7 +2330,7 @@ with pkgs;
 
   roundcube = callPackage ../servers/roundcube { };
 
-  roundcubePlugins = dontRecurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
+  roundcubePlugins = recurseIntoAttrs (callPackage ../servers/roundcube/plugins { });
 
   rsyslog = callPackage ../tools/system/rsyslog {
     withHadoop = false; # Currently Broken
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index eb69a04b807b..e30de0007d0a 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -18,7 +18,6 @@
         nodePackages_latest
         platformioPackages
         rPackages
-        roundcubePlugins
         sourceHanPackages
         windows
         ;
