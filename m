From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] backrest.services.default: improve service
Date: Sun, 12 Jul 2026 11:33:24 +0000
Message-ID: <541020.patch.85c000dd170b@nixpkgs.nixlore.dev>
In-Reply-To: <541020@nixpkgs.nixlore.dev>
References: <541020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541020/commits/85c000dd170bf374525232b6d7d6fdb4e2ae68b0
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: M0ustach3 <37956764+M0ustach3@users.noreply.github.com>
Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/backrest/modular-service.nix | 11 +++++++++--
 pkgs/by-name/ba/backrest/service.nix     |  2 ++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/backrest/modular-service.nix b/nixos/tests/backrest/modular-service.nix
index d7fa33569d1c..db40f85c4926 100644
--- a/nixos/tests/backrest/modular-service.nix
+++ b/nixos/tests/backrest/modular-service.nix
@@ -24,6 +24,11 @@
   testScript = /* py */ ''
     machine.succeed("mkdir -p /srv/backup-source")
     machine.succeed("echo 'important backup data' > /srv/backup-source/data.txt")
+
+    machine.succeed("echo 'root owned data' > /srv/backup-source/root.txt")
+    machine.succeed("chown root:root /srv/backup-source/root.txt")
+    machine.succeed("chmod 600 /srv/backup-source/root.txt")
+
     machine.succeed("echo 'testpass' > /srv/restic-password")
 
     machine.start_job("backrest.service")
@@ -33,9 +38,11 @@
     machine.succeed("curl -fsS http://localhost:9898")
 
     # Trigger a backup manually via the API and wait for it to complete
-    machine.succeed("curl -fsS -X POST -H 'Content-Type: application/json' -d '{\"value\": \"test-backup\"}' http://localhost:9898/v1.Backrest/Backup")
+    machine.succeed("""curl -fsS -X POST -H 'Content-Type: application/json' -d '{"value": "test-backup"}' http://localhost:9898/v1.Backrest/Backup""")
 
-    machine.succeed("${hostPkgs.restic}/bin/restic -r /var/lib/backrest/restic-repo --password-file /srv/restic-password ls latest | grep -q data.txt")
+    restic_cmd = "${hostPkgs.restic}/bin/restic -r /var/lib/backrest/restic-repo --password-file /srv/restic-password"
+    machine.succeed(f"{restic_cmd} ls latest | grep -q data.txt")
+    machine.succeed(f"{restic_cmd} ls latest | grep -q root.txt")
   '';
 
   meta.maintainers = with lib.maintainers; [ phanirithvij ];
diff --git a/pkgs/by-name/ba/backrest/service.nix b/pkgs/by-name/ba/backrest/service.nix
index 4e30b397cac7..8d5e72e9c152 100644
--- a/pkgs/by-name/ba/backrest/service.nix
+++ b/pkgs/by-name/ba/backrest/service.nix
@@ -84,6 +84,8 @@ in
         DynamicUser = true;
         StateDirectory = "backrest";
         Environment = "HOME=${cfg.dataDir}";
+        AmbientCapabilities = [ "CAP_DAC_READ_SEARCH" ];
+        CapabilityBoundingSet = [ "CAP_DAC_READ_SEARCH" ];
       };
     };
   };
