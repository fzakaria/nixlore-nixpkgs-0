From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/immich: fix eval with `settings == null`
Date: Mon, 06 Oct 2025 22:07:48 +0000
Message-ID: <449271.patch.f1e52abf0d36@nixpkgs.nixlore.dev>
In-Reply-To: <449271@nixpkgs.nixlore.dev>
References: <449271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449271/commits/f1e52abf0d364f44d6351dc824d29271a29ae254
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the module without declarative settings previously failed with

    error: attribute 'settingsFile' missing
---
 nixos/modules/services/web-apps/immich.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
index c1958ffffd2e..5d89a2757863 100644
--- a/nixos/modules/services/web-apps/immich.nix
+++ b/nixos/modules/services/web-apps/immich.nix
@@ -377,7 +377,7 @@ in
         IMMICH_MEDIA_LOCATION = cfg.mediaLocation;
         IMMICH_MACHINE_LEARNING_URL = "http://localhost:3003";
       }
-      // lib.optionalAttrs (cfg.settings != null || cfg.settingsFile != null) {
+      // lib.optionalAttrs (cfg.settings != null) {
         IMMICH_CONFIG_FILE = "/run/immich/config.json";
       };
 
