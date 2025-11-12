From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rauc: make service closer to upstream
Date: Wed, 12 Nov 2025 11:34:10 +0000
Message-ID: <460905.patch.a3c3bcffa469@nixpkgs.nixlore.dev>
In-Reply-To: <460905@nixpkgs.nixlore.dev>
References: <460905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460905/commits/a3c3bcffa4695820b5b6c5a847b861f7a495ede9
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/rauc.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/hardware/rauc.nix b/nixos/modules/services/hardware/rauc.nix
index d991c2f33fa0..e42d7d02a5ae 100644
--- a/nixos/modules/services/hardware/rauc.nix
+++ b/nixos/modules/services/hardware/rauc.nix
@@ -149,15 +149,19 @@ in
   config = mkMerge [
     (mkIf cfg.enable {
       systemd.services.rauc = {
-        description = "RAUC A/B update service";
+        description = "RAUC Update Service";
+        documentation = [ "https://rauc.readthedocs.io" ];
         wants = [ "basic.target" ];
         wantedBy = [ "multi-user.target" ];
         after = [
           "dbus.service"
         ];
         serviceConfig = {
-          Type = "simple";
-          ExecStart = "${lib.getExe cfg.package} --conf=${configFile} service";
+          Type = "dbus";
+          BusName = "de.pengutronix.rauc";
+          ExecStart = "${lib.getExe cfg.package} --conf=${configFile} --mount=/run/rauc/mnt service";
+          RuntimeDirectory = "rauc/mnt";
+          MountFlags = "slave";
           StateDirectory = baseNameOf cfg.dataDir;
           WorkingDirectory = cfg.dataDir;
         };
@@ -174,6 +178,7 @@ in
     (mkIf (cfg.enable && cfg.mark-good.enable) {
       systemd.services.rauc-mark-good = {
         description = "RAUC Good-marking service";
+        documentation = [ "https://rauc.readthedocs.io" ];
         wantedBy = [ "multi-user.target" ];
         after = [
           "rauc.service"
