From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/pantheon: Use epiphany without granite
Date: Sun, 11 Oct 2026 02:27:02 +0000
Message-ID: <572665.patch.dc6e5b087490@nixpkgs.nixlore.dev>
In-Reply-To: <572665@nixpkgs.nixlore.dev>
References: <572665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572665/commits/dc6e5b087490ea33a9e0f1530848f96fcc2c1eec
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately new styling issues happen on every GNOME updates.
---
 nixos/modules/services/desktop-managers/pantheon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 2f91d8796110..7cfcb21454e0 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -326,6 +326,7 @@ in
     (mkIf serviceCfg.apps.enable {
       environment.systemPackages = utils.removePackagesByName (
         [
+          pkgs.epiphany
           pkgs.gnome-font-viewer
           pkgs.file-roller
           pkgs.papers
@@ -347,7 +348,6 @@ in
             elementary-tasks
             elementary-terminal
             elementary-videos
-            epiphany
           ]
           ++ lib.optionals config.services.flatpak.enable [
             # Only install appcenter if flatpak is enabled before
