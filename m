From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/matter-server: fix service with enableStrictShellChecks enabled
Date: Tue, 25 Aug 2026 17:12:57 +0000
Message-ID: <556461.patch.7c85b4a84dd9@nixpkgs.nixlore.dev>
In-Reply-To: <556461@nixpkgs.nixlore.dev>
References: <556461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556461/commits/7c85b4a84dd934a493c448665e5fcd1608567a2d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/matter-server.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
index ac9058aeae7a..d960ab9ae468 100644
--- a/nixos/modules/services/home-automation/matter-server.nix
+++ b/nixos/modules/services/home-automation/matter-server.nix
@@ -71,7 +71,7 @@ in
         # specified. This symlinks /data at the systemd-managed
         # /var/lib/matter-server, so all files get dropped into the state
         # directory.
-        ln -s $STATE_DIRECTORY $RUNTIME_DIRECTORY/data
+        ln -s "$STATE_DIRECTORY" "$RUNTIME_DIRECTORY/data"
 
         # Create directories to hold certificates and OTA updates.
         CERT_DIR="$CACHE_DIRECTORY/certs"
@@ -87,8 +87,8 @@ in
                 vendorid = vendorId;
                 storage-path = storagePath;
                 log-level = cfg.logLevel;
-                paa-root-cert-dir = "$CERT_DIR";
-                ota-provider-dir = "$OTA_UPDATE_DIR";
+                paa-root-cert-dir = ''"$CERT_DIR"'';
+                ota-provider-dir = ''"$OTA_UPDATE_DIR"'';
               }
               // cfg.extraArgs
             )
