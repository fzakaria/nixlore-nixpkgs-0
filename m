From: "fred21O4" <67189813+fred21O4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] r2modman: handle ror2mm:// links (#410692)
Date: Thu, 14 Aug 2025 12:24:20 +0000
Message-ID: <433643.patch.63ea3b08b493@nixpkgs.nixlore.dev>
In-Reply-To: <433643@nixpkgs.nixlore.dev>
References: <433643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433643/commits/63ea3b08b493fee69aa70f0e8cd2bc40399d3236
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow r2modman to handle ror2mm://

This change allows users to install mods using the "Install with Mod Manager" button on Thunderstore

(cherry picked from commit 772af2695ba80c339fd476ae80adf31671c9b224)
---
 pkgs/by-name/r2/r2modman/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix
index cef3abad2691..f19d69f84771 100644
--- a/pkgs/by-name/r2/r2modman/package.nix
+++ b/pkgs/by-name/r2/r2modman/package.nix
@@ -95,11 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = "r2modman";
-      exec = "r2modman";
+      exec = "r2modman %U";
       icon = "r2modman";
       desktopName = "r2modman";
       comment = finalAttrs.meta.description;
       categories = [ "Game" ];
+      mimeTypes = [ "x-scheme-handler/ror2mm" ];
       keywords = [
         "launcher"
         "mod manager"
