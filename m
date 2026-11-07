From: "Thejesh" <35212698+thejesh23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/influxdb2: fix option name in assertion message
Date: Sat, 07 Nov 2026 21:11:52 +0000
Message-ID: <584696.patch.d62aa3e3686c@nixpkgs.nixlore.dev>
In-Reply-To: <584696@nixpkgs.nixlore.dev>
References: <584696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584696/commits/d62aa3e3686c5088c1a5ae120baf3b952098ac3b
X-GitHub-Login: thejesh23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message pointed users at services.influxdb2.config, which does not
exist; the option is services.influxdb2.settings.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/databases/influxdb2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/influxdb2.nix b/nixos/modules/services/databases/influxdb2.nix
index 2797a55a0023..b079287e014e 100644
--- a/nixos/modules/services/databases/influxdb2.nix
+++ b/nixos/modules/services/databases/influxdb2.nix
@@ -418,7 +418,7 @@ in
     assertions = [
       {
         assertion = !(hasAttr "bolt-path" cfg.settings) && !(hasAttr "engine-path" cfg.settings);
-        message = "services.influxdb2.config: bolt-path and engine-path should not be set as they are managed by systemd";
+        message = "services.influxdb2.settings: bolt-path and engine-path should not be set as they are managed by systemd";
       }
     ]
     ++ flatten (
