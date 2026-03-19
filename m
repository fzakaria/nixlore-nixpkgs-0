From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/82] nixos/test-driver: stream nspawn container journal
Date: Thu, 19 Mar 2026 06:10:26 +0000
Message-ID: <501226.patch.a4fa7a935f32@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/a4fa7a935f321696274c5a0df4a1c76138acf6fa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/test_driver/machine/__init__.py       | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 9a80e2b88c6a..a78ebb721986 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1510,6 +1510,52 @@ class NspawnMachine(BaseMachine):
         )
         return (cp.returncode, cp.stdout)
 
+    def _stream_journal(self) -> None:
+        assert self.process is not None, "Container not started"
+        journal_path = self.state_dir / "var/log/journal"
+
+        # 1. Wait for the directory to actually be created by the container
+        self.log(f"Waiting for journal at {journal_path}...")
+        max_attempts = 10
+        attempts = 0
+        while not journal_path.exists() and attempts < max_attempts:
+            time.sleep(1)
+            attempts += 1
+
+        if not journal_path.exists():
+            self.log(f"Error: Journal directory {journal_path} never appeared.")
+            return
+
+        # 2. Start the journalctl process
+        # Using a loop here handles cases where journalctl might exit unexpectedly
+        while self.process.poll() is None:  # While the container is still running
+            with subprocess.Popen(
+                ["journalctl", "-f", "-D", journal_path, "-o", "short-monotonic"],
+                stdout=subprocess.PIPE,
+                stderr=subprocess.STDOUT,
+                text=True,
+                bufsize=1,  # Line buffered.
+            ) as log_proc:
+                assert log_proc.stdout is not None, (
+                    "Failed to capture journalctl output"
+                )
+                try:
+                    for line in iter(log_proc.stdout.readline, ""):
+                        if line:
+                            self.log_serial(line.rstrip())
+                        if self.process.poll() is not None:
+                            break
+                except Exception as e:
+                    self.log(f"Error while reading journalctl output: {e}")
+                finally:
+                    log_proc.terminate()
+                    log_proc.wait()
+
+            # If we reach here, journalctl stopped while the container is still running.
+            # Wait a moment before retrying to avoid CPU pegging if something is wrong.
+            if self.process.poll() is None:
+                time.sleep(1)
+
     def start(self) -> None:
         if self.process is not None:
             return
@@ -1528,6 +1574,9 @@ class NspawnMachine(BaseMachine):
 
         self.log(f"systemd-nspawn running (pid {self.pid})")
 
+        journal_thread = threading.Thread(target=self._stream_journal, daemon=True)
+        journal_thread.start()
+
     def wait_for_shutdown(self) -> None:
         if self.process is None:
             return
