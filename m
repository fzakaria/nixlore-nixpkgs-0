From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/82] nixos/test-driver: thread-safe polling of nspawn container journal
Date: Thu, 19 Mar 2026 06:10:41 +0000
Message-ID: <501226.patch.6d466ecb8ede@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/6d466ecb8ede6cc8bdd99be85b1e4c2932ef0b04
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, on shutdown of the systemd-nspawn containers the reference
to the nspawn process could become `None` which would crash the thread
that streams the container's journal.

We grab and hold on to a reference to the nspawn process in order to
detect that process's termination gracefully.
---
 .../test-driver/src/test_driver/machine/__init__.py    | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index bd020818c529..104f8939212f 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1546,6 +1546,10 @@ class NspawnMachine(BaseMachine):
         assert self.process is not None, "Container not started"
         journal_path = self.state_dir / "var/log/journal"
 
+        # Grab a reference to the process here so we can continue polling
+        # the container process to see if it has exited.
+        proc = self.process
+
         # 1. Wait for the directory to actually be created by the container
         self.log(f"Waiting for journal at {journal_path}...")
         max_attempts = 10
@@ -1560,7 +1564,7 @@ class NspawnMachine(BaseMachine):
 
         # 2. Start the journalctl process
         # Using a loop here handles cases where journalctl might exit unexpectedly
-        while self.process.poll() is None:  # While the container is still running
+        while proc.poll() is None:  # While the container is still running
             with subprocess.Popen(
                 [
                     "journalctl",
@@ -1581,7 +1585,7 @@ class NspawnMachine(BaseMachine):
                     for line in iter(log_proc.stdout.readline, ""):
                         if line:
                             self.log_serial(line.rstrip())
-                        if self.process.poll() is not None:
+                        if proc.poll() is not None:
                             break
                 except Exception as e:
                     self.log(f"Error while reading journalctl output: {e}")
@@ -1591,7 +1595,7 @@ class NspawnMachine(BaseMachine):
 
             # If we reach here, journalctl stopped while the container is still running.
             # Wait a moment before retrying to avoid CPU pegging if something is wrong.
-            if self.process.poll() is None:
+            if proc.poll() is None:
                 time.sleep(1)
 
     def start(self) -> None:
