From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] ethercat: fix updateScript to skip dev tags
Date: Wed, 18 Nov 2026 20:06:52 +0000
Message-ID: <590055.patch.6ea47e0e8695@nixpkgs.nixlore.dev>
In-Reply-To: <590055@nixpkgs.nixlore.dev>
References: <590055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590055/commits/6ea47e0e8695c2ad412ede2fb7e66ed301deaac4
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repository has a 1.7-dev tag next to the releases, and gitUpdater takes the highest tag, so the bot tried to update 1.6.13 to the development version 1.7-dev, which does not build. Ignore tags that end in -dev. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/et/ethercat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 6823f9aa4939..e586a6f69551 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     kernelModule = import ./kernel-module.nix finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = gitUpdater { ignoredVersions = "-dev$"; };
   };
 
   meta = {
