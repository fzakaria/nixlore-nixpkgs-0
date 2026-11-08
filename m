From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dux-files: restore use of packaged systemd unit
Date: Sun, 08 Nov 2026 22:33:35 +0000
Message-ID: <585153.patch.8814c271a6b1@nixpkgs.nixlore.dev>
In-Reply-To: <585153@nixpkgs.nixlore.dev>
References: <585153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585153/commits/8814c271a6b124215b9e9ce2a916e85a0411db78
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/dux-files.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/programs/dux-files.nix b/nixos/modules/programs/dux-files.nix
index db977f2efb98..bf60c1beb831 100644
--- a/nixos/modules/programs/dux-files.nix
+++ b/nixos/modules/programs/dux-files.nix
@@ -53,20 +53,11 @@ in
     services.dbus.packages = [ cfg.package ];
     security.polkit.enable = lib.mkDefault true;
 
+    systemd.packages = lib.mkIf cfg.systemd.enable [ cfg.package ];
+
     systemd.user.services.dfiles = lib.mkIf cfg.systemd.enable {
-      description = "Dux Files";
-      documentation = [ "https://github.com/duxlabs-dev/dux-files" ];
-      after = [ cfg.systemd.target ];
-      partOf = [ cfg.systemd.target ];
       wantedBy = [ cfg.systemd.target ];
       restartIfChanged = cfg.systemd.restartIfChanged;
-      serviceConfig = {
-        Type = "simple";
-        ExecStart = "${lib.getExe cfg.package} run --session --hidden --keep-running";
-        Restart = "on-failure";
-        RestartSec = 2;
-        Slice = "app.slice";
-      };
     };
 
     xdg.portal = lib.mkIf cfg.portal.enable {
