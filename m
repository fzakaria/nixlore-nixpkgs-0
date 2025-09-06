From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: RFC: change `Machine.systemctl` to use `Machine.succeed`
Date: Sat, 06 Sep 2025 12:54:33 +0000
Message-ID: <440661.patch.c8dae31f1950@nixpkgs.nixlore.dev>
In-Reply-To: <440661@nixpkgs.nixlore.dev>
References: <440661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440661/commits/c8dae31f1950e07477b8b5e180bbf328bba236a5
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously we used `Machine.execute`, which doesn't actually check that
the command succeeded (it just returns the (status code, output).

I grepped around and didn't find anywhere in nixpkgs where we do
anything with a failing `Machine.systemctl` call. We did have a number
of places that explicitly check the result and fail the test, which now
no longer needs to happen.
---
 .../src/test_driver/machine/__init__.py       | 29 +++++--------------
 nixos/tests/aesmd.nix                         |  6 ++--
 nixos/tests/incus/lxd-to-incus.nix            |  2 +-
 nixos/tests/lxd/preseed.nix                   |  2 +-
 nixos/tests/paretosecurity.nix                |  3 +-
 nixos/tests/pass-secret-service.nix           |  4 +--
 nixos/tests/rtkit.nix                         |  8 ++---
 nixos/tests/xscreensaver.nix                  |  6 ++--
 8 files changed, 20 insertions(+), 40 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 8115a5967a2d..c31ed52d59c7 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -338,7 +338,7 @@ class Machine:
                 raise RequestedAssertionFailed(f'unit "{unit}" reached state "{state}"')
 
             if state == "inactive":
-                status, jobs = self.systemctl("list-jobs --full 2>&1", user)
+                jobs = self.systemctl("list-jobs --full 2>&1", user)
                 if "No jobs" in jobs:
                     info = self.get_unit_info(unit, user)
                     if info["ActiveState"] == state:
@@ -355,14 +355,7 @@ class Machine:
             retry(check_active, timeout)
 
     def get_unit_info(self, unit: str, user: str | None = None) -> dict[str, str]:
-        status, lines = self.systemctl(f'--no-pager show "{unit}"', user)
-        if status != 0:
-            raise RequestedAssertionFailed(
-                f'retrieving systemctl info for unit "{unit}"'
-                + ("" if user is None else f' under user "{user}"')
-                + f" failed with exit code {status}"
-            )
-
+        lines = self.systemctl(f'--no-pager show "{unit}"', user)
         line_pattern = re.compile(r"^([^=]+)=(.*)$")
 
         def tuple_from_line(line: str) -> tuple[str, str]:
@@ -382,16 +375,10 @@ class Machine:
         property: str,
         user: str | None = None,
     ) -> str:
-        status, lines = self.systemctl(
+        lines = self.systemctl(
             f'--no-pager show "{unit}" --property="{property}"',
             user,
         )
-        if status != 0:
-            raise RequestedAssertionFailed(
-                f'retrieving systemctl property "{property}" for unit "{unit}"'
-                + ("" if user is None else f' under user "{user}"')
-                + f" failed with exit code {status}"
-            )
 
         invalid_output_message = (
             f'systemctl show --property "{property}" "{unit}"'
@@ -405,7 +392,7 @@ class Machine:
         assert match[1] == property, invalid_output_message
         return match[2]
 
-    def systemctl(self, q: str, user: str | None = None) -> tuple[int, str]:
+    def systemctl(self, q: str, user: str | None = None) -> str:
         """
         Runs `systemctl` commands with optional support for
         `systemctl --user`
@@ -421,12 +408,12 @@ class Machine:
         """
         if user is not None:
             q = q.replace("'", "\\'")
-            return self.execute(
+            return self.succeed(
                 f"su -l {user} --shell /bin/sh -c "
                 "$'XDG_RUNTIME_DIR=/run/user/`id -u` "
                 f"systemctl --user {q}'"
             )
-        return self.execute(f"systemctl {q}")
+        return self.succeed(f"systemctl {q}")
 
     def require_unit_state(self, unit: str, require_state: str = "active") -> None:
         with self.nested(
@@ -782,10 +769,10 @@ class Machine:
         with self.nested(f"waiting for TCP port {port} on {addr} to be closed"):
             retry(port_is_closed, timeout)
 
-    def start_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
+    def start_job(self, jobname: str, user: str | None = None) -> str:
         return self.systemctl(f"start {jobname}", user)
 
-    def stop_job(self, jobname: str, user: str | None = None) -> tuple[int, str]:
+    def stop_job(self, jobname: str, user: str | None = None) -> str:
         return self.systemctl(f"stop {jobname}", user)
 
     def wait_for_job(self, jobname: str) -> None:
diff --git a/nixos/tests/aesmd.nix b/nixos/tests/aesmd.nix
index b7939508b0e3..cda75c405b0b 100644
--- a/nixos/tests/aesmd.nix
+++ b/nixos/tests/aesmd.nix
@@ -53,8 +53,7 @@
     in
     ''
       def get_aesmd_pid():
-        status, main_pid = machine.systemctl("show --property MainPID --value aesmd.service")
-        assert status == 0, "Could not get MainPID of aesmd.service"
+        main_pid = machine.systemctl("show --property MainPID --value aesmd.service")
         return main_pid.strip()
 
       with subtest("aesmd.service starts"):
@@ -88,8 +87,7 @@
         assert aesmd_config == "whitelist url = http://nixos.org\nproxy type = direct\ndefault quoting type = ecdsa_256\n", "aesmd.conf differs"
 
       with subtest("aesmd.service without quote provider library has correct LD_LIBRARY_PATH"):
-        status, environment = machine.systemctl("show --property Environment --value aesmd.service")
-        assert status == 0, "Could not get Environment of aesmd.service"
+        environment = machine.systemctl("show --property Environment --value aesmd.service")
         env_by_name = dict(entry.split("=", 1) for entry in environment.split())
         assert not env_by_name["LD_LIBRARY_PATH"], "LD_LIBRARY_PATH is not empty"
 
diff --git a/nixos/tests/incus/lxd-to-incus.nix b/nixos/tests/incus/lxd-to-incus.nix
index db1ef4d5c6a4..ab3c00c6dc91 100644
--- a/nixos/tests/incus/lxd-to-incus.nix
+++ b/nixos/tests/incus/lxd-to-incus.nix
@@ -80,7 +80,7 @@ import ../make-test-python.nix (
 
     testScript = ''
       def lxd_wait_for_preseed(_) -> bool:
-        _, output = machine.systemctl("is-active lxd-preseed.service")
+        output = machine.systemctl("is-active lxd-preseed.service")
         return ("inactive" in output)
 
       def lxd_instance_is_up(_) -> bool:
diff --git a/nixos/tests/lxd/preseed.nix b/nixos/tests/lxd/preseed.nix
index 5214da911709..4bca4d55e474 100644
--- a/nixos/tests/lxd/preseed.nix
+++ b/nixos/tests/lxd/preseed.nix
@@ -54,7 +54,7 @@ import ../make-test-python.nix (
 
     testScript = ''
       def wait_for_preseed(_) -> bool:
-        _, output = machine.systemctl("is-active lxd-preseed.service")
+        output = machine.systemctl("is-active lxd-preseed.service")
         return ("inactive" in output)
 
       machine.wait_for_unit("sockets.target")
diff --git a/nixos/tests/paretosecurity.nix b/nixos/tests/paretosecurity.nix
index 9c4c51271ad5..a2d8bab8f690 100644
--- a/nixos/tests/paretosecurity.nix
+++ b/nixos/tests/paretosecurity.nix
@@ -70,8 +70,7 @@
         'paretosecurity-user',
         'paretosecurity-user.timer'
     ]:
-        status, out = xfce.systemctl("is-enabled " + unit, "alice")
-        assert status == 0, f"Unit {unit} is not enabled (status: {status}): {out}"
+        xfce.systemctl("is-enabled " + unit, "alice")
     xfce.succeed("xdotool mousemove 460 10")
     xfce.wait_for_text("Pareto Security")
     xfce.succeed("xdotool click 1")
diff --git a/nixos/tests/pass-secret-service.nix b/nixos/tests/pass-secret-service.nix
index de07cfd47a49..79f62f00cd62 100644
--- a/nixos/tests/pass-secret-service.nix
+++ b/nixos/tests/pass-secret-service.nix
@@ -61,13 +61,13 @@
           machine.send_chars("${user.password}\n")
           machine.wait_until_succeeds("pgrep -u alice bash")
 
-          _, output = machine.systemctl("status dbus-org.freedesktop.secrets --no-pager", "alice")
+          output = machine.systemctl("status dbus-org.freedesktop.secrets --no-pager", "alice")
           assert "Active: inactive (dead)" in output
 
       with subtest("Service starts after a client tries to talk to the D-Bus API"):
           machine.send_chars("secrets-dbus-init; touch ${ready-file}\n")
           machine.wait_for_file("${ready-file}")
-          _, output = machine.systemctl("status dbus-org.freedesktop.secrets --no-pager", "alice")
+          output = machine.systemctl("status dbus-org.freedesktop.secrets --no-pager", "alice")
           assert "Active: active (running)" in output
     '';
 }
diff --git a/nixos/tests/rtkit.nix b/nixos/tests/rtkit.nix
index d884a588a16e..96724d3d3b16 100644
--- a/nixos/tests/rtkit.nix
+++ b/nixos/tests/rtkit.nix
@@ -135,12 +135,8 @@
 
       def get_pid(node: Machine, unit: str, user: Optional[str] = None) -> int:
           node.wait_for_unit(unit, user=user)
-          (status, out) = node.systemctl(f"show -P MainPID {unit}", user=user)
-          if status == 0:
-              return int(out.strip())
-          else:
-              node.log(out)
-              raise Exception(f"unable to determine MainPID of {unit} (systemctl exit code {status})")
+          out = node.systemctl(f"show -P MainPID {unit}", user=user)
+          return int(out.strip())
 
       def assert_sched(node: Machine, pid: int, policy: Optional[str] = None, priority: Optional[int] = None):
           out = node.succeed(f"chrt -p {pid}")
diff --git a/nixos/tests/xscreensaver.nix b/nixos/tests/xscreensaver.nix
index 27f496cb9def..2bb8ab537da4 100644
--- a/nixos/tests/xscreensaver.nix
+++ b/nixos/tests/xscreensaver.nix
@@ -59,21 +59,21 @@
   testScript = ''
     ok.wait_for_x()
     ok.wait_for_unit("xscreensaver", "alice")
-    _, output_ok = ok.systemctl("status xscreensaver", "alice")
+    output_ok = ok.systemctl("status xscreensaver", "alice")
     assert 'To prevent the kernel from randomly unlocking' not in output_ok
     assert 'your screen via the out-of-memory killer' not in output_ok
     assert '"xscreensaver-auth" must be setuid root' not in output_ok
 
     empty_wrapperPrefix.wait_for_x()
     empty_wrapperPrefix.wait_for_unit("xscreensaver", "alice")
-    _, output_empty_wrapperPrefix = empty_wrapperPrefix.systemctl("status xscreensaver", "alice")
+    output_empty_wrapperPrefix = empty_wrapperPrefix.systemctl("status xscreensaver", "alice")
     assert 'To prevent the kernel from randomly unlocking' in output_empty_wrapperPrefix
     assert 'your screen via the out-of-memory killer' in output_empty_wrapperPrefix
     assert '"xscreensaver-auth" must be setuid root' in output_empty_wrapperPrefix
 
     bad_wrapperPrefix.wait_for_x()
     bad_wrapperPrefix.wait_for_unit("xscreensaver", "alice")
-    _, output_bad_wrapperPrefix = bad_wrapperPrefix.systemctl("status xscreensaver", "alice")
+    output_bad_wrapperPrefix = bad_wrapperPrefix.systemctl("status xscreensaver", "alice")
     assert 'To prevent the kernel from randomly unlocking' in output_bad_wrapperPrefix
     assert 'your screen via the out-of-memory killer' in output_bad_wrapperPrefix
     assert '"xscreensaver-auth" must be setuid root' in output_bad_wrapperPrefix
