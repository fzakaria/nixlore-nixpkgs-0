From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests: recourse into
Date: Mon, 04 Aug 2025 08:17:53 +0000
Message-ID: <430856.patch.ee6ba1c420cf@nixpkgs.nixlore.dev>
In-Reply-To: <430856@nixpkgs.nixlore.dev>
References: <430856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430856/commits/ee6ba1c420cff7a641f7b60134bdbe428ae06405
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makes it so nixpkgs-review is running tests
---
 pkgs/top-level/all-packages.nix    | 2 +-
 pkgs/top-level/packages-config.nix | 3 +++
 pkgs/top-level/release.nix         | 2 --
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..69c3ee1a00ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -119,7 +119,7 @@ with pkgs;
     You should not evaluate entire Nixpkgs without measures to handle failing packages.
   '';
 
-  tests = callPackages ../test { };
+  tests = lib.recurseIntoAttrs (callPackages ../test { });
 
   defaultPkgConfigPackages =
     # We don't want nix-env -q to enter this, because all of these are aliases.
diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
index 7cf415ac8050..b90bbcb080a8 100644
--- a/pkgs/top-level/packages-config.nix
+++ b/pkgs/top-level/packages-config.nix
@@ -43,5 +43,8 @@
       # show up in search results or repository tracking services that consume our
       # packages.json https://github.com/NixOS/nixpkgs/issues/244966
       minimal-bootstrap = { };
+
+      # This makes it so that tests are not appering on search.nixos.org
+      tests = { };
     };
 }
diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index ce84a3b25f42..79912d1cdab3 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -419,8 +419,6 @@ let
           "aarch64-linux"
         ];
 
-        tests = packagePlatforms pkgs.tests;
-
         # Language packages disabled in https://github.com/NixOS/nixpkgs/commit/ccd1029f58a3bb9eca32d81bf3f33cb4be25cc66
 
         #emacsPackages = packagePlatforms pkgs.emacsPackages;
