From: "norude" <fedor.tryfanau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.create_ap: require needed devices
Date: Sat, 28 Mar 2026 20:47:17 +0000
Message-ID: <504491.patch.5cb8da54bd5c@nixpkgs.nixlore.dev>
In-Reply-To: <504491@nixpkgs.nixlore.dev>
References: <504491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504491/commits/5cb8da54bd5cbb978e75d53ad2c09e9bd0b60b5c
X-GitHub-Login: norude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/create_ap.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
index a67f11f2a6ac..e66bfa8e8a82 100644
--- a/nixos/modules/services/networking/create_ap.nix
+++ b/nixos/modules/services/networking/create_ap.nix
@@ -42,7 +42,11 @@ in
       services.create_ap = {
         wantedBy = [ "multi-user.target" ];
         description = "Create AP Service";
-        after = [ "network.target" ];
+        after = [
+          "network.target"
+          "sys-subsystem-net-devices-${cfg.settings.WIFI_IFACE}.device"
+          "sys-subsystem-net-devices-${cfg.settings.INTERNET_IFACE}.device"
+        ];
         restartTriggers = [ configFile ];
         serviceConfig = {
           ExecStart = "${pkgs.linux-wifi-hotspot}/bin/create_ap --config ${configFile}";
