From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] nixos/immich: fix eval with `settings == null`
Date: Tue, 07 Oct 2025 17:44:30 +0000
Message-ID: <449581.patch.205e8ae42e84@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/205e8ae42e843605daadb28e59b8304103f1d4d3
X-GitHub-Login: Sander-Mirck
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
 
