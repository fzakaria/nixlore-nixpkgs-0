From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] nixos/test-driver: capture nspawn screenshots
Date: Fri, 17 Jul 2026 22:48:45 +0000
Message-ID: <543078.patch.90ad9c9db40b@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078/commits/90ad9c9db40bfd1e52d2239f25778154e98f36b3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nspawn machines have no QEMU monitor, so the shared screenshot helper
currently fails with:

    Screenshots are not supported by NspawnMachine

Capture the root window with xwd into the shared directory, then convert
it to PPM on the host for the existing PNG and OCR paths. Install xwd
only in instrumented nspawn containers.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 .../src/test_driver/machine/__init__.py       | 33 +++++++++++++++++++
 .../modules/testing/test-instrumentation.nix  |  9 ++++-
 2 files changed, 41 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 03e2b1cb5b3a..265b9fc47dc8 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -626,6 +626,10 @@ class BaseMachine(ABC):
 
     @contextmanager
     def _managed_screenshot(self) -> Generator[Path]:
+        """
+        Take a screenshot and yield the path to its PPM file.
+        The file will be deleted when leaving the generator.
+        """
         raise MachineError(f"Screenshots are not supported by {type(self).__name__}")
         yield Path()
 
@@ -1667,6 +1671,35 @@ class NspawnMachine(BaseMachine):
         with self.nested("waiting for the X11 server"):
             retry(check_x, as_timedelta(timeout))
 
+    @contextmanager
+    def _managed_screenshot(self) -> Generator[Path]:
+        # xwd writes inside the container and xwdtopnm reads on the host, so
+        # the intermediate files must live in their shared directory.
+        with tempfile.TemporaryDirectory(dir=self.shared_dir) as shared_td:
+            shared_path = Path(shared_td)
+            xwd_path = shared_path / "screen.xwd"
+            ppm_path = shared_path / "screen.ppm"
+            machine_xwd_path = Path("/tmp/shared") / shared_path.name / xwd_path.name
+
+            self.succeed(
+                make_command(
+                    [
+                        "xwd",
+                        "-root",
+                        "-silent",
+                        "-out",
+                        machine_xwd_path,
+                    ]
+                )
+            )
+            with ppm_path.open("wb") as ppm:
+                ret = subprocess.run(["xwdtopnm", xwd_path], stdout=ppm)
+            if ret.returncode != 0:
+                raise MachineError(
+                    f"Cannot convert screenshot (xwdtopnm returned code {ret.returncode})"
+                )
+            yield ppm_path
+
     def ssh_backdoor_command(self) -> str:
         # documented in systemd-ssh-generator(8) and https://systemd.io/CONTAINER_INTERFACE/
         socket_path = f"/run/systemd/nspawn/unix-export/{self.name}/ssh"
diff --git a/nixos/modules/testing/test-instrumentation.nix b/nixos/modules/testing/test-instrumentation.nix
index 47890479a4c9..c050e2dc9381 100644
--- a/nixos/modules/testing/test-instrumentation.nix
+++ b/nixos/modules/testing/test-instrumentation.nix
@@ -230,7 +230,14 @@ in
     ];
 
     # `xwininfo' is used by the test driver to query open windows.
-    environment.systemPackages = [ pkgs.xwininfo ];
+    environment.systemPackages = [
+      pkgs.xwininfo
+    ]
+    ++ lib.optional config.boot.isNspawnContainer (
+      # Unlike a QEMU machine, an nspawn container has no monitor that can
+      # capture its display, so the test driver uses `xwd' inside the container.
+      pkgs.xwd
+    );
 
     # Log everything to the serial console.
     services.journald.settings.Journal = {
