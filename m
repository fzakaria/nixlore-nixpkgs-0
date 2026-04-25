From: "tsukumo" <contact@tsukumo.f5.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wpa_supplicant: add extraConfigFiles to BindReadOnlyPaths
Date: Sat, 25 Apr 2026 19:28:04 +0000
Message-ID: <513435.patch.821d9852410c@nixpkgs.nixlore.dev>
In-Reply-To: <513435@nixpkgs.nixlore.dev>
References: <513435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513435/commits/821d9852410c7b45d7d36eb49ea1f7474272b293
X-GitHub-Login: Thukumo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Include `cfg.extraConfigFiles` in `serviceConfig.BindReadOnlyPaths`
to allow the hardened service to read configuration files located
outside the Nix store (e.g., in /run/agenix).

Signed-off-by: tsukumo <contact@tsukumo.f5.si>
---
 nixos/modules/services/networking/wpa_supplicant.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/wpa_supplicant.nix b/nixos/modules/services/networking/wpa_supplicant.nix
index 04cbe84308df..0e092de5e609 100644
--- a/nixos/modules/services/networking/wpa_supplicant.nix
+++ b/nixos/modules/services/networking/wpa_supplicant.nix
@@ -158,6 +158,7 @@ let
           builtins.storeDir
           "/etc/"
         ]
+        ++ cfg.extraConfigFiles
         ++ lib.optional (cfg.secretsFile != null) cfg.secretsFile;
         DeviceAllow = "/dev/rfkill rw";
         LockPersonality = true;
