From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] redmine: drop aanderse from maintainers
Date: Fri, 04 Dec 2026 21:39:25 +0000
Message-ID: <597674.patch.91a787ca9d17@nixpkgs.nixlore.dev>
In-Reply-To: <597674@nixpkgs.nixlore.dev>
References: <597674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597674/commits/91a787ca9d1747652fc481235435aebd13cab450
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/redmine.nix             | 5 -----
 pkgs/by-name/re/redmine/package.nix | 1 -
 2 files changed, 6 deletions(-)

diff --git a/nixos/tests/redmine.nix b/nixos/tests/redmine.nix
index 1d87c18d8cb3..9a82aa8105b9 100644
--- a/nixos/tests/redmine.nix
+++ b/nixos/tests/redmine.nix
@@ -5,8 +5,6 @@
 }:
 
 with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
-
 let
   redmineTest =
     { name, type }:
@@ -28,9 +26,6 @@ let
         machine.wait_for_open_port(3000)
         machine.succeed("curl --fail http://localhost:3000/")
       '';
-    }
-    // {
-      meta.maintainers = [ maintainers.aanderse ];
     };
 in
 {
diff --git a/pkgs/by-name/re/redmine/package.nix b/pkgs/by-name/re/redmine/package.nix
index ba9b2e8325c7..f714981d0f14 100644
--- a/pkgs/by-name/re/redmine/package.nix
+++ b/pkgs/by-name/re/redmine/package.nix
@@ -111,7 +111,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     changelog = "https://www.redmine.org/projects/redmine/wiki/changelog";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      aanderse
       felixsinger
       megheaiulian
     ];
