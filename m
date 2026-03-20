From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xdg: Add xdg-utils to portal package list
Date: Fri, 20 Mar 2026 17:59:40 +0000
Message-ID: <501691.patch.0ec49e12d8de@nixpkgs.nixlore.dev>
In-Reply-To: <501691@nixpkgs.nixlore.dev>
References: <501691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501691/commits/0ec49e12d8de900ef345470d294aef8cb514da4e
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/xdg: fmt
nixos/xdg: Add xdg-utils to portal package list
---
 nixos/modules/config/xdg/portal.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
index 6bc6ce5e33e7..92e84fa9b2dd 100644
--- a/nixos/modules/config/xdg/portal.nix
+++ b/nixos/modules/config/xdg/portal.nix
@@ -113,7 +113,11 @@ in
   config =
     let
       cfg = config.xdg.portal;
-      packages = [ pkgs.xdg-desktop-portal ] ++ cfg.extraPortals;
+      packages = [
+        pkgs.xdg-desktop-portal
+        pkgs.xdg-utils
+      ]
+      ++ cfg.extraPortals;
     in
     mkIf cfg.enable {
       warnings = lib.optional (cfg.configPackages == [ ] && cfg.config == { }) ''
