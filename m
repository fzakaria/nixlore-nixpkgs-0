From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: Remove single-use trivial utility method
Date: Sat, 13 Dec 2025 16:18:34 +0000
Message-ID: <470477.patch.6534d3771b05@nixpkgs.nixlore.dev>
In-Reply-To: <470477@nixpkgs.nixlore.dev>
References: <470477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470477/commits/6534d3771b0580ac47526c01c85278d3fd1da126
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 3 ---
 nixos/tests/mysql/mysql-autobackup.nix                    | 2 +-
 2 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 31ea0d1364ae..926b743b17b2 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -790,9 +790,6 @@ class Machine:
     def stop_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
         return self.systemctl(f"stop {jobname}", user)
 
-    def wait_for_job(self, jobname: str) -> None:
-        self.wait_for_unit(jobname)
-
     def connect(self) -> None:
         def shell_ready(timeout_secs: int) -> bool:
             """We sent some data from the backdoor service running on the guest
diff --git a/nixos/tests/mysql/mysql-autobackup.nix b/nixos/tests/mysql/mysql-autobackup.nix
index 09de1d46f93c..a28475e84a67 100644
--- a/nixos/tests/mysql/mysql-autobackup.nix
+++ b/nixos/tests/mysql/mysql-autobackup.nix
@@ -52,7 +52,7 @@ let
 
         with subtest("Do a backup and wait for it to start"):
             machine.start_job("automysqlbackup.service")
-            machine.wait_for_job("automysqlbackup.service")
+            machine.wait_for_unit("automysqlbackup.service")
 
         with subtest("wait for backup file and check that data appears in backup"):
             machine.wait_for_file("/var/backup/mysql/daily/testdb")
