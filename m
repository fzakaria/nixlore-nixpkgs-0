From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nodePackages{,_latest}: eval and build
Date: Tue, 02 Sep 2025 20:08:09 +0000
Message-ID: <439705.patch.b21e41849e39@nixpkgs.nixlore.dev>
In-Reply-To: <439705@nixpkgs.nixlore.dev>
References: <439705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439705/commits/b21e41849e39f06c77eacf671390e08fd0f8d1e3
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24fe5f5e2e0f57ad62091472eb43c1f1e0a4cec3)
---
 pkgs/top-level/all-packages.nix    | 4 ++--
 pkgs/top-level/packages-config.nix | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3e413f304d2f..67a73685265e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3641,9 +3641,9 @@ with pkgs;
 
   importNpmLock = callPackages ../build-support/node/import-npm-lock { };
 
-  nodePackages_latest = dontRecurseIntoAttrs nodejs_latest.pkgs;
+  nodePackages_latest = recurseIntoAttrs nodejs_latest.pkgs;
 
-  nodePackages = dontRecurseIntoAttrs nodejs.pkgs;
+  nodePackages = recurseIntoAttrs nodejs.pkgs;
 
   node2nix = nodePackages.node2nix;
 
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 9a40eb9daba6..edd217c539c4 100644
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
