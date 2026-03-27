From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/bulwark: always set TELEMETRY_DATA_DIR
Date: Fri, 27 Mar 2026 18:59:59 +0000
Message-ID: <504200.patch.93db3aca12af@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200/commits/93db3aca12afe21f43bd6fe1d93b75b7157e93b2
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bulwark reads the telemetry state dir to resolve consent even when
telemetry is off, falling back to <package>/data in the store. The
resulting ENOENT also aborted the version-check scheduler.
---
 nixos/modules/services/web-apps/bulwark.nix | 6 +++---
 nixos/tests/bulwark.nix                     | 3 +++
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 6978b56429f0..f0910d24fa43 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -787,6 +787,9 @@ in
         PORT = toString cfg.port;
         ADMIN_STATE_DIR = cfg.admin_state_dir;
         VERSION_CHECK_DATA_DIR = cfg.version_check_data_dir;
+        # Read (and created) even with telemetry off to resolve consent state;
+        # otherwise falls back to <package>/data/telemetry in the store.
+        TELEMETRY_DATA_DIR = cfg.telemetry.data_dir;
         BULWARK_UPDATE_CHECK = if cfg.updateCheck.enabled then "on" else "off";
         BULWARK_TELEMETRY = if cfg.telemetry.enabled then "on" else "off";
       }
@@ -799,9 +802,6 @@ in
       }
       // optionalAttrs cfg.updateCheck.enabled {
         BULWARK_UPDATE_CHECK_URL = cfg.updateCheck.url;
-      }
-      // optionalAttrs cfg.telemetry.enabled {
-        TELEMETRY_DATA_DIR = cfg.telemetry.data_dir;
       };
     };
   };
diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
index bc19bacca7e4..e78fa3203d04 100644
--- a/nixos/tests/bulwark.nix
+++ b/nixos/tests/bulwark.nix
@@ -22,5 +22,8 @@
 
     status = machine.succeed("curl -f http://localhost:3000/api/health")
     assert json.loads(status)["status"] == "healthy", "The fetched config does not match"
+
+    machine.wait_until_succeeds("journalctl -u bulwark | grep -q 'scheduler not started'")
+    machine.fail("journalctl -u bulwark | grep -q 'init skipped'")
   '';
 }
