From: "Sokhibjon Orzikulov" <sakhib@orzklv.uz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] e-imzo: add autostart option
Date: Tue, 14 Jul 2026 15:12:09 +0000
Message-ID: <541835.patch.1906a49dc2c6@nixpkgs.nixlore.dev>
In-Reply-To: <541835@nixpkgs.nixlore.dev>
References: <541835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541835/commits/1906a49dc2c6ad1e0509ff54a7d488fb6ba3d775
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/e-imzo.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/security/e-imzo.nix b/nixos/modules/services/security/e-imzo.nix
index 1755a2054255..7178084beaaf 100644
--- a/nixos/modules/services/security/e-imzo.nix
+++ b/nixos/modules/services/security/e-imzo.nix
@@ -12,6 +12,10 @@ in
     services.e-imzo = {
       enable = lib.mkEnableOption "E-IMZO";
 
+      autostart = lib.mkEnableOption "auto startup" // {
+        default = true;
+      };
+
       package = lib.mkPackageOption pkgs "e-imzo" {
         extraDescription = "Official mirror deletes old versions as soon as they release new one. Feel free to use either unstable or your own custom e-imzo package and ping maintainer.";
       };
@@ -22,17 +26,17 @@ in
     systemd.user.services.e-imzo = {
       enable = true;
       description = "E-IMZO, uzbek state web signing service";
-      documentation = [ "https://github.com/xinux-org/e-imzo" ];
+      documentation = [ "https://git.oss.uzinfocom.uz/xinux/e-imzo-manager/" ];
 
-      after = [
+      wants = [
         "network-online.target"
         "graphical.target"
       ];
-      wants = [
+      after = lib.optionals cfg.autostart [
         "network-online.target"
         "graphical.target"
       ];
-      wantedBy = [ "default.target" ];
+      wantedBy = lib.optionals cfg.autostart [ "default.target" ];
 
       serviceConfig = {
         Type = "simple";
