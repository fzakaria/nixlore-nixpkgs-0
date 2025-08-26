From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages{,_latest}: eval and build
Date: Tue, 26 Aug 2025 17:17:24 +0000
Message-ID: <437192.patch.24fe5f5e2e0f@nixpkgs.nixlore.dev>
In-Reply-To: <437192@nixpkgs.nixlore.dev>
References: <437192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437192/commits/24fe5f5e2e0f57ad62091472eb43c1f1e0a4cec3
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 4 ++--
 pkgs/top-level/packages-config.nix | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6806540f7d95..bacb29c72b2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3461,9 +3461,9 @@ with pkgs;
 
   importNpmLock = callPackages ../build-support/node/import-npm-lock { };
 
-  nodePackages_latest = dontRecurseIntoAttrs nodejs_latest.pkgs;
+  nodePackages_latest = recurseIntoAttrs nodejs_latest.pkgs;
 
-  nodePackages = dontRecurseIntoAttrs nodejs.pkgs;
+  nodePackages = recurseIntoAttrs nodejs.pkgs;
 
   node2nix = nodePackages.node2nix;
 
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index eb69a04b807b..324a8f181c30 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -14,8 +14,6 @@
         fusePackages
         gns3Packages
         haskellPackages
-        nodePackages
-        nodePackages_latest
         platformioPackages
         rPackages
         roundcubePlugins
