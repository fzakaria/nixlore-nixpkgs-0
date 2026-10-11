From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/pantheon: Replace evince with papers
Date: Sun, 11 Oct 2026 02:27:01 +0000
Message-ID: <572665.patch.2e5e4d11be15@nixpkgs.nixlore.dev>
In-Reply-To: <572665@nixpkgs.nixlore.dev>
References: <572665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572665/commits/2e5e4d11be15709e2961553cbfb77da58116a4c3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/evince/commit/ce545eb13010ec29ce2851695d134ea687df45ed
---
 nixos/modules/services/desktop-managers/pantheon.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 9ff9d1a02539..2f91d8796110 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -324,12 +324,11 @@ in
     })
 
     (mkIf serviceCfg.apps.enable {
-      programs.evince.enable = mkDefault (notExcluded pkgs.evince);
-
       environment.systemPackages = utils.removePackagesByName (
         [
           pkgs.gnome-font-viewer
           pkgs.file-roller
+          pkgs.papers
         ]
         ++ (
           with pkgs.pantheon;
