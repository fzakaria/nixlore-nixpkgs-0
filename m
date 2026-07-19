From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river{,-classic}: mark aarch64-linux as a badPlatform
Date: Sun, 19 Jul 2026 00:25:50 +0000
Message-ID: <543366.patch.08aabd98a7c1@nixpkgs.nixlore.dev>
In-Reply-To: <543366@nixpkgs.nixlore.dev>
References: <543366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543366/commits/08aabd98a7c1cdd3c7c441fa199849fd0f2758db
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These both run out of memory (using >100GiB) while building.

See also https://hydra.nixos.org/build/337732450
and https://hydra.nixos.org/build/337732451.

(cherry picked from commit 19a52e1c29c23f34d4e71dadcd83616a1ad63859)
---
 pkgs/by-name/ri/river-classic/package.nix | 4 ++++
 pkgs/by-name/ri/river/package.nix         | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/by-name/ri/river-classic/package.nix b/pkgs/by-name/ri/river-classic/package.nix
index 74e6f2d6b834..bd6bac085614 100644
--- a/pkgs/by-name/ri/river-classic/package.nix
+++ b/pkgs/by-name/ri/river-classic/package.nix
@@ -104,5 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
       rodrgz
     ];
     platforms = lib.platforms.linux;
+    badPlatforms = [
+      # Runs out of memory (using > 100GiB) while building
+      "aarch64-linux"
+    ];
   };
 })
diff --git a/pkgs/by-name/ri/river/package.nix b/pkgs/by-name/ri/river/package.nix
index 7e317651dba9..b6f492388d48 100644
--- a/pkgs/by-name/ri/river/package.nix
+++ b/pkgs/by-name/ri/river/package.nix
@@ -108,5 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     mainProgram = "river";
     platforms = lib.platforms.linux;
+    badPlatforms = [
+      # Runs out of memory (using > 100GiB) while building
+      "aarch64-linux"
+    ];
   };
 })
