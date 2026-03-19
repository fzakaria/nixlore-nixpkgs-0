From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/82] nixos/test-driver: add machine name to all log output
Date: Thu, 19 Mar 2026 06:10:27 +0000
Message-ID: <501226.patch.0e1d359e467f@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/0e1d359e467f40cc90f25d12dbff09df7f1520d6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/machine/__init__.py | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index a78ebb721986..373b0f4d5a1d 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -581,10 +581,8 @@ class BaseMachine(ABC):
 
     def cleanup_statedir(self) -> None:
         shutil.rmtree(self.state_dir)
-        self.logger.log(f"deleting machine state directory {self.state_dir}")
-        self.logger.log(
-            "if you want to keep the machine state, pass --keep-machine-state"
-        )
+        self.log(f"deleting machine state directory {self.state_dir}")
+        self.log("if you want to keep the machine state, pass --keep-machine-state")
 
     def copy_from_machine(self, source: str, target_dir: str = "") -> None:
         """Copy a file from the machine (specified by an in-machine source path) to a path
@@ -1443,7 +1441,7 @@ class NspawnMachine(BaseMachine):
         systemd_nspawn_pid = None
         for line_bytes in self.process.stdout:
             line = line_bytes.decode()
-            print(line, end="")
+            self.log(line.rstrip())
 
             systemd_nspawn_pid_prefix = "systemd-nspawn's PID is "
             if line.startswith(systemd_nspawn_pid_prefix):
