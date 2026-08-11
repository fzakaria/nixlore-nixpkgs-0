From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/test-driver: honor retry deadlines
Date: Tue, 11 Aug 2026 00:52:38 +0000
Message-ID: <551321.patch.2e90548003fa@nixpkgs.nixlore.dev>
In-Reply-To: <551321@nixpkgs.nixlore.dev>
References: <551321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551321/commits/2e90548003fa9c6cc6f68870401bfa0a44a66433
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

retry previously invoked its predicate once more after the timeout and passed a
last_try boolean for that call. A blocking final call could therefore overrun
the requested timeout without bound.

Stop starting predicate calls after the deadline and pass the remaining time,
or None for an unbounded retry. Preserve successful results from calls started
before the deadline. Update in-tree users, the test-script type stub, tests and
the release notes for the public predicate contract change.
---
 .../manual/release-notes/rl-2611.section.md   |   8 ++
 .../lib/test-driver/src/test_driver/driver.py |  16 ++-
 .../src/test_driver/machine/__init__.py       | 130 ++++++++++--------
 nixos/lib/test-script-prepend.py              |   6 +-
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/atop.nix                          |   8 +-
 nixos/tests/custom-ca.nix                     |  23 +++-
 nixos/tests/lomiri-music-app.nix              |   8 +-
 nixos/tests/lomiri.nix                        |  40 +++---
 nixos/tests/netbird.nix                       |   2 +-
 nixos/tests/nixos-test-driver/retry.nix       |  56 ++++++++
 nixos/tests/shadps4.nix                       |   6 +-
 nixos/tests/sway.nix                          |  26 ++--
 nixos/tests/swayfx.nix                        |  26 ++--
 nixos/tests/sx.nix                            |   2 +-
 nixos/tests/terminal-emulators.nix            |   2 +-
 16 files changed, 230 insertions(+), 130 deletions(-)
 create mode 100644 nixos/tests/nixos-test-driver/retry.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e30c213f0bc0..61998d6e3263 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -84,6 +84,14 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- The predicate passed to the NixOS test driver's globally exported `retry`
+  helper now receives the remaining timeout in seconds as a `float`, or `None`
+  for an unbounded retry. Previously it received a `last_try` boolean and was
+  called once more after the timeout. Predicates which used `last_try` must be
+  updated for the new contract. A timeout less than or equal to zero now makes
+  no attempt. Explicitly passing `timeout=None` now retries indefinitely; omit
+  `timeout` to use the default timeout of 15 minutes.
+
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index a3891313b817..1899a5700593 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -585,20 +585,22 @@ class Driver:
                 if timeout is None:
                     timeout = dt.timedelta(minutes=15)
 
-                def condition(last: bool) -> bool:
-                    if last:
-                        driver.logger.info(
-                            f"Last chance for {self.condition.description}"
-                        )
+                def condition(_timeout: float | None) -> bool:
                     ret = self.condition.check(force=True)
-                    if not ret and not last:
+                    if not ret:
                         driver.logger.info(
                             f"({self.condition.description} failure not fatal yet)"
                         )
                     return ret
 
                 with driver.logger.nested(f"waiting for {self.condition.description}"):
-                    retry(condition, timeout=timeout)
+                    try:
+                        retry(condition, timeout=timeout)
+                    except RequestedAssertionFailed:
+                        driver.logger.info(
+                            f"Timed out waiting for {self.condition.description}"
+                        )
+                        raise
 
         if fun_ is None:
             return Poll
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index b215b0f02b00..f08eb3959c30 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -106,21 +106,28 @@ def make_command(args: list) -> str:
     return " ".join(map(shlex.quote, (map(str, args))))
 
 
+_DEFAULT_RETRY_TIMEOUT = dt.timedelta(minutes=15)
+
+
 def retry(
-    fn: Callable,
-    timeout_seconds: int | dt.timedelta | None = None,
-    timeout: dt.timedelta | None = None,
+    fn: Callable[[float | None], bool],
+    timeout_seconds: Duration | None = None,
+    timeout: dt.timedelta | None = _DEFAULT_RETRY_TIMEOUT,
 ) -> None:
     """Call the given function repeatedly, with a one second interval between
     retries, until it returns True or a timeout is reached.
 
-    Note that the timeout shown will include the time of the last attempted run.
-
     Has a default timeout of 15 minutes which can be modified.
     The ``timeout_seconds`` argument is deprecated. Use ``timeout`` instead.
+
+    The function receives the time remaining, or None for an unbounded retry.
+    The timeout is checked between calls, so a call which started before the
+    deadline may finish after it.
+    A timeout less than or equal to zero makes no call.
+    Passing ``timeout=None`` retries indefinitely.
     """
     if timeout_seconds is not None:
-        if timeout is not None:
+        if timeout is not _DEFAULT_RETRY_TIMEOUT:
             raise TypeError(
                 "retry() got both 'timeout' and 'timeout_seconds' arguments. Pass only 'timeout'"
             )
@@ -130,23 +137,20 @@ def retry(
             )
         timeout = as_timedelta(timeout_seconds)
 
-    if timeout is None:
-        timeout = dt.timedelta(minutes=15)
     start_time = time.monotonic()
+    deadline = float("inf") if timeout is None else start_time + timeout.total_seconds()
 
-    def elapsed() -> dt.timedelta:
-        return dt.timedelta(seconds=time.monotonic() - start_time)
-
-    while elapsed() < timeout:
-        if fn(False):
+    while (remaining := deadline - time.monotonic()) > 0:
+        if fn(None if timeout is None else remaining):
             return
-        time.sleep(1)
+        if (remaining := deadline - time.monotonic()) > 0:
+            time.sleep(min(1, remaining))
 
-    if not fn(True):
-        raise RequestedAssertionFailed(
-            f"action timed out after {elapsed().total_seconds():.2f} seconds "
-            f"(timeout={timeout.total_seconds()})"
-        )
+    elapsed = time.monotonic() - start_time
+    timeout_display = None if timeout is None else timeout.total_seconds()
+    raise RequestedAssertionFailed(
+        f"action timed out after {elapsed:.2f} seconds (timeout={timeout_display})"
+    )
 
 
 class QemuStartCommand:
@@ -382,7 +386,7 @@ class BaseMachine(ABC):
         """
         _warn_if_numeric_duration(timeout, "wait_for_unit")
 
-        def check_active(_last_try: bool) -> bool:
+        def check_active(_timeout: float | None) -> bool:
             state = self.get_unit_property(unit, "ActiveState", user)
             if state == "failed":
                 raise RequestedAssertionFailed(f'unit "{unit}" reached state "{state}"')
@@ -532,7 +536,7 @@ class BaseMachine(ABC):
         _warn_if_numeric_duration(timeout, "wait_until_succeeds")
         output = ""
 
-        def check_success(_last_try: bool) -> bool:
+        def check_success(_timeout: float | None) -> bool:
             nonlocal output
             status, output = self.execute(command, timeout=timeout)
             return status == 0
@@ -550,7 +554,7 @@ class BaseMachine(ABC):
         _warn_if_numeric_duration(timeout, "wait_until_fails")
         output = ""
 
-        def check_failure(_last_try: bool) -> bool:
+        def check_failure(_timeout: float | None) -> bool:
             nonlocal output
             status, output = self.execute(command, timeout=timeout)
             return status != 0
@@ -589,7 +593,7 @@ class BaseMachine(ABC):
         """
         _warn_if_numeric_duration(timeout, "wait_for_file")
 
-        def check_file(_last_try: bool) -> bool:
+        def check_file(_timeout: float | None) -> bool:
             status, _ = self.execute(f"test -e {filename}")
             return status == 0
 
@@ -608,7 +612,7 @@ class BaseMachine(ABC):
         """
         _warn_if_numeric_duration(timeout, "wait_for_open_port")
 
-        def port_is_open(_last_try: bool) -> bool:
+        def port_is_open(_timeout: float | None) -> bool:
             status, _ = self.execute(f"nc -z {addr} {port}")
             return status == 0
 
@@ -632,7 +636,7 @@ class BaseMachine(ABC):
             "-uU" if is_datagram else "-U",
         ]
 
-        def socket_is_open(_last_try: bool) -> bool:
+        def socket_is_open(_timeout: float | None) -> bool:
             status, _ = self.execute(f"nc {' '.join(nc_flags)} {addr}")
             return status == 0
 
@@ -653,7 +657,7 @@ class BaseMachine(ABC):
         """
         _warn_if_numeric_duration(timeout, "wait_for_closed_port")
 
-        def port_is_closed(_last_try: bool) -> bool:
+        def port_is_closed(_timeout: float | None) -> bool:
             status, _ = self.execute(f"nc -z {addr} {port}")
             return status != 0
 
@@ -956,18 +960,22 @@ class QemuMachine(BaseMachine):
         """
         _warn_if_numeric_duration(timeout, "wait_until_tty_matches")
         matcher = re.compile(regexp)
+        last_text = ""
 
-        def tty_matches(last_try: bool) -> bool:
-            text = self.get_tty_text(tty)
-            if last_try:
-                self.log(
-                    f"Last chance to match /{regexp}/ on TTY{tty}, "
-                    f"which currently contains: {text}"
-                )
-            return len(matcher.findall(text)) > 0
+        def tty_matches(_timeout: float | None) -> bool:
+            nonlocal last_text
+            last_text = self.get_tty_text(tty)
+            return len(matcher.findall(last_text)) > 0
 
         with self.nested(f"waiting for {regexp} to appear on tty {tty}"):
-            retry(tty_matches, as_timedelta(timeout))
+            try:
+                retry(tty_matches, as_timedelta(timeout))
+            except RequestedAssertionFailed:
+                self.log(
+                    f"Timed out matching /{regexp}/ on TTY{tty}. "
+                    f"The last observed contents were: {last_text}"
+                )
+                raise
 
     def dump_tty_contents(self, tty: str) -> None:
         """Debugging: Dump the contents of the TTY<n>"""
@@ -1129,7 +1137,7 @@ class QemuMachine(BaseMachine):
         """
         _warn_if_numeric_duration(timeout, "wait_for_file")
 
-        def check_file(_last_try: bool) -> bool:
+        def check_file(_timeout: float | None) -> bool:
             status, _ = self.execute(f"test -e {filename}")
             return status == 0
 
@@ -1261,19 +1269,25 @@ class QemuMachine(BaseMachine):
         """
         _warn_if_numeric_duration(timeout, "wait_for_text")
 
-        def screen_matches(last_try: bool) -> bool:
-            variants = self.get_screen_text_variants()
-            for text in variants:
+        last_variants: list[str] = []
+
+        def screen_matches(_timeout: float | None) -> bool:
+            nonlocal last_variants
+            last_variants = self.get_screen_text_variants()
+            for text in last_variants:
                 if re.search(regex, text) is not None:
                     return True
 
-            if last_try:
-                self.log(f"Last OCR attempt failed. Text was: {variants}")
-
             return False
 
         with self.nested(f"waiting for {regex} to appear on screen"):
-            retry(screen_matches, as_timedelta(timeout))
+            try:
+                retry(screen_matches, timeout=as_timedelta(timeout))
+            except RequestedAssertionFailed:
+                self.log(
+                    f"OCR timed out. Text from the last attempt was: {last_variants}"
+                )
+                raise
 
     def wait_for_console_text(
         self, regex: str, timeout: Duration | None = None
@@ -1290,7 +1304,7 @@ class QemuMachine(BaseMachine):
         # to match multiline regexes.
         console = io.StringIO()
 
-        def console_matches(_last_try: bool, block: bool = False) -> bool:
+        def console_matches(_timeout: float | None, block: bool = False) -> bool:
             nonlocal console
             try:
                 while True:
@@ -1308,7 +1322,7 @@ class QemuMachine(BaseMachine):
             if timeout is not None:
                 retry(console_matches, as_timedelta(timeout))
             else:
-                console_matches(False, block=True)
+                console_matches(None, block=True)
 
     def get_console_log(self) -> str:
         """
@@ -1471,7 +1485,7 @@ class QemuMachine(BaseMachine):
         """
         _warn_if_numeric_duration(timeout, "wait_for_x")
 
-        def check_x(_last_try: bool) -> bool:
+        def check_x(_timeout: float | None) -> bool:
             cmd = (
                 "journalctl -b SYSLOG_IDENTIFIER=systemd | "
                 + 'grep "Reached target Current graphical"'
@@ -1499,19 +1513,23 @@ class QemuMachine(BaseMachine):
         """
         _warn_if_numeric_duration(timeout, "wait_for_window")
         pattern = re.compile(regexp)
+        last_names: list[str] = []
 
-        def window_is_visible(last_try: bool) -> bool:
-            names = self.get_window_names()
-            if last_try:
-                self.log(
-                    f"Last chance to match {regexp} on the window list,"
-                    + " which currently contains: "
-                    + ", ".join(names)
-                )
-            return any(pattern.search(name) for name in names)
+        def window_is_visible(_timeout: float | None) -> bool:
+            nonlocal last_names
+            last_names = self.get_window_names()
+            return any(pattern.search(name) for name in last_names)
 
         with self.nested("waiting for a window to appear"):
-            retry(window_is_visible, as_timedelta(timeout))
+            try:
+                retry(window_is_visible, as_timedelta(timeout))
+            except RequestedAssertionFailed:
+                self.log(
+                    f"Timed out matching {regexp} on the window list. "
+                    + "The last observed window list was: "
+                    + ", ".join(last_names)
+                )
+                raise
 
     def forward_port(self, host_port: int = 8080, guest_port: int = 80) -> None:
         """
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index cc72a008b826..a1b89fbae8d3 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -110,9 +110,9 @@ def polling_condition(
 
 
 def retry(
-    fn: Callable,
-    timeout_seconds: int | dt.timedelta | None = None,
-    timeout: dt.timedelta | None = None,
+    fn: Callable[[float | None], bool],
+    timeout_seconds: int | float | dt.timedelta | None = None,
+    timeout: dt.timedelta | None = dt.timedelta(minutes=15),
 ) -> None:
     pass
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 8a8b7850867b..660ab4449d4c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -156,6 +156,7 @@ in
     multi-arch-test = runTest ./nixos-test-driver/multi-arch-test.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
     console-timeout = runTest ./nixos-test-driver/console-timeout.nix;
+    retry = runTest ./nixos-test-driver/retry.nix;
     options-doc-regression = import ./nixos-test-driver/options-doc-regression.nix { inherit pkgs; };
     driver-timeout =
       pkgs.runCommand "ensure-timeout-induced-failure"
diff --git a/nixos/tests/atop.nix b/nixos/tests/atop.nix
index 376c44f9bd88..3c20345f18b9 100644
--- a/nixos/tests/atop.nix
+++ b/nixos/tests/atop.nix
@@ -57,12 +57,10 @@ let
         + ''
           with subtest("atop.service should write some data to /var/log/atop"):
 
-              def has_data_files(last: bool) -> bool:
+              def has_data_files(_remaining: float | None) -> bool:
                   files = int(machine.succeed("ls -1 /var/log/atop | wc -l"))
                   if files == 0:
                       machine.log("Did not find at least one 1 data file")
-                      if not last:
-                          machine.log("Will retry...")
                       return False
                   return True
 
@@ -82,12 +80,10 @@ let
 
           with subtest("atopacct.service should write data to /run/pacct_shadow.d"):
 
-              def has_data_files(last: bool) -> bool:
+              def has_data_files(_remaining: float | None) -> bool:
                   files = int(machine.succeed("ls -1 /run/pacct_shadow.d | wc -l"))
                   if files == 0:
                       machine.log("Did not find at least one 1 data file")
-                      if not last:
-                          machine.log("Will retry...")
                       return False
                   return True
 
diff --git a/nixos/tests/custom-ca.nix b/nixos/tests/custom-ca.nix
index 2606c21da0dd..13c48d574a3e 100644
--- a/nixos/tests/custom-ca.nix
+++ b/nixos/tests/custom-ca.nix
@@ -144,6 +144,10 @@ let
 
       testScript = ''
         from typing import Tuple
+
+        from test_driver.errors import RequestedAssertionFailed
+
+
         def execute_as(user: str, cmd: str) -> Tuple[int, str]:
             """
             Run a shell command as a specific user.
@@ -156,14 +160,23 @@ let
             Wait until a X11 window of a given user appears.
             """
 
-            def window_is_visible(last_try: bool) -> bool:
-                ret, stdout = execute_as(user, f"xdotool search --onlyvisible --class {cls}")
-                if last_try:
-                    machine.log(f"Last chance to match {cls} on the window list")
+            last_stdout = ""
+
+            def window_is_visible(_remaining: float | None) -> bool:
+                nonlocal last_stdout
+                ret, last_stdout = execute_as(
+                    user, f"xdotool search --onlyvisible --class {cls}"
+                )
                 return ret == 0
 
             with machine.nested("Waiting for a window to appear"):
-                retry(window_is_visible)
+                try:
+                    retry(window_is_visible)
+                except RequestedAssertionFailed:
+                    machine.log(
+                        f"Timed out matching {cls}. Last xdotool output: {last_stdout}"
+                    )
+                    raise
 
 
         machine.start()
diff --git a/nixos/tests/lomiri-music-app.nix b/nixos/tests/lomiri-music-app.nix
index b44251e75bb4..cf886a1d41ba 100644
--- a/nixos/tests/lomiri-music-app.nix
+++ b/nixos/tests/lomiri-music-app.nix
@@ -106,8 +106,8 @@ in
     startColor: str = "${ocrStartColor}"
 
     # Based on terminal-emulators.nix' check_for_pink
-    def check_for_color(color: str) -> Callable[[bool], bool]:
-        def check_for_color_retry(final=False) -> bool:
+    def check_for_color(color: str) -> Callable[[float | None], bool]:
+        def check_for_color_retry(_remaining: float | None) -> bool:
             with tempfile.NamedTemporaryFile() as tmpin:
                 machine.send_monitor_command("screendump {}".format(tmpin.name))
 
@@ -160,7 +160,7 @@ in
 
         # Ensure pause colours isn't present already
         assert (
-            check_for_color(pauseColor)(True) == False
+            check_for_color(pauseColor)(None) == False
         ), "pauseColor {} was present on the screen before we selected anything!".format(pauseColor)
 
         machine.succeed("xdotool mousemove 25 120 click 1") # Select the track
@@ -173,7 +173,7 @@ in
 
         # Ensure play colours isn't present already
         assert (
-            check_for_color(startColor)(True) == False
+            check_for_color(startColor)(None) == False
         ), "startColor {} was present on the screen before we were expecting it to be!".format(startColor)
 
         machine.succeed("xdotool mousemove 860 480 click 1") # Pause track (only works if app can actually decode the file)
diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 61893abe91a1..19a62af2c58c 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -90,10 +90,11 @@ let
     from collections.abc import Callable
     import tempfile
     import subprocess
+    import time
 
     # Based on terminal-emulators.nix' check_for_pink
-    def check_for_color(color: str) -> Callable[[bool], bool]:
-      def check_for_color_retry(final=False) -> bool:
+    def check_for_color(color: str) -> Callable[[float | None], bool]:
+      def check_for_color_retry(_remaining: float | None) -> bool:
         with tempfile.NamedTemporaryFile() as tmpin:
           machine.send_monitor_command("screendump {}".format(tmpin.name))
 
@@ -111,25 +112,18 @@ let
 
       return check_for_color_retry
 
-    def check_for_color_continued_presence(color: str) -> Callable[[bool], bool]:
-      colorFunc: Callable[[bool], bool] = check_for_color(color)
-      def check_for_color_continued_presence_retry(final=False) -> bool:
-        colorPresent: bool = colorFunc(final)
-
-        if final:
-          # If it fails now, retry handles the exception raising.
-          # Otherwise, we passed.
-          return colorPresent
-        else:
-          if colorPresent:
-            # We want retry to continue running us until the timeout, so signal failure.
-            return False
-          else:
-            # Color disappeared
-            raise Exception(
-              "color {} has disappeared from the screen!".format(color)
-            )
-      return check_for_color_continued_presence_retry
+    def ensure_color_continued_presence(color: str, duration: float) -> None:
+      color_func = check_for_color(color)
+      deadline = time.monotonic() + duration
+
+      while True:
+        if not color_func(None):
+          raise Exception(
+            "color {} has disappeared from the screen!".format(color)
+          )
+        if (remaining := deadline - time.monotonic()) <= 0:
+          return
+        time.sleep(min(1, remaining))
 
     def ensure_terminal_running() -> None:
       """
@@ -140,7 +134,7 @@ let
       with machine.nested("Waiting for the screen to have terminalTextColor {} on it:".format(terminalTextColor)):
         retry(check_for_color(terminalTextColor))
       with machine.nested("Ensuring terminalTextColor {} stays present on the screen:".format(terminalTextColor)):
-        retry(fn=check_for_color_continued_presence(terminalTextColor), timeout_seconds=5)
+        ensure_color_continued_presence(terminalTextColor, duration=5)
 
     def change_tty_back_forth(ttynumMain: int, ttynumDiff: int) -> None:
       """
@@ -189,7 +183,7 @@ let
       with machine.nested("Waiting for the screen to have launcherColor {} on it:".format(launcherColor)):
         retry(check_for_color(launcherColor))
       with machine.nested("Ensuring launcherColor {} stays present on the screen:".format(launcherColor)):
-        retry(fn=check_for_color_continued_presence(launcherColor), timeout_seconds=30)
+        ensure_color_continued_presence(launcherColor, duration=30)
 
       # Display "hangs" since qtmir bump? Not sure why. Switch to a different tty and back, and ensure that launcher button is still shown
       change_tty_back_forth(ttynumMain, ttynumDiff)
diff --git a/nixos/tests/netbird.nix b/nixos/tests/netbird.nix
index 2dae10e77017..35bd7e04db58 100644
--- a/nixos/tests/netbird.nix
+++ b/nixos/tests/netbird.nix
@@ -68,7 +68,7 @@
       return ret, output
 
     def wait_until_rcode(node, cmd, rcode=0, retries=30, **kwargs):
-      def check_success(_last_try):
+      def check_success(_remaining):
         nonlocal output
         ret, output = run_with_debug(node, cmd, **kwargs)
         return ret == rcode
diff --git a/nixos/tests/nixos-test-driver/retry.nix b/nixos/tests/nixos-test-driver/retry.nix
new file mode 100644
index 000000000000..39cb72ec7b00
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/retry.nix
@@ -0,0 +1,56 @@
+{
+  name = "retry";
+
+  nodes = { };
+
+  testScript = ''
+    import datetime as dt
+    import time
+
+    from test_driver.errors import RequestedAssertionFailed
+
+
+    unbounded_arguments = []
+    retry(
+        lambda remaining: unbounded_arguments.append(remaining) or True,
+        timeout=None,
+    )
+    assert unbounded_arguments == [None]
+
+    attempts = 0
+
+    def slow_failure(remaining: float | None) -> bool:
+        global attempts
+        assert remaining is not None and remaining > 0
+        attempts += 1
+        time.sleep(0.05)
+        return False
+
+    with t.assertRaises(RequestedAssertionFailed):
+        retry(slow_failure, timeout=dt.timedelta(seconds=0.01))
+    assert attempts == 1
+
+    late_success_attempts = 0
+
+    def late_success(remaining: float | None) -> bool:
+        global late_success_attempts
+        assert remaining is not None and remaining > 0
+        late_success_attempts += 1
+        time.sleep(0.02)
+        return True
+
+    retry(late_success, timeout=dt.timedelta(seconds=0.01))
+    assert late_success_attempts == 1
+
+    zero_timeout_attempts = 0
+
+    def zero_timeout(_remaining: float | None) -> bool:
+        global zero_timeout_attempts
+        zero_timeout_attempts += 1
+        return True
+
+    with t.assertRaises(RequestedAssertionFailed):
+        retry(zero_timeout, timeout=dt.timedelta(0))
+    assert zero_timeout_attempts == 0
+  '';
+}
diff --git a/nixos/tests/shadps4.nix b/nixos/tests/shadps4.nix
index b5d0dfbb54ae..eb8dec1634d3 100644
--- a/nixos/tests/shadps4.nix
+++ b/nixos/tests/shadps4.nix
@@ -59,8 +59,8 @@
     openorbisColor: str = "#306082"
 
     # Based on terminal-emulators.nix' check_for_pink
-    def check_for_color(color: str) -> Callable[[bool], bool]:
-        def check_for_color_retry(final=False) -> bool:
+    def check_for_color(color: str) -> Callable[[float | None], bool]:
+        def check_for_color_retry(_remaining: float | None) -> bool:
             with tempfile.NamedTemporaryFile() as tmpin:
                 machine.send_monitor_command("screendump {}".format(tmpin.name))
 
@@ -83,7 +83,7 @@
     with subtest("running example works"):
         # Ensure that chosen openorbis logo colour isn't present already
         assert (
-            check_for_color(openorbisColor)(True) == False
+            check_for_color(openorbisColor)(None) == False
         ), "openorbisColor {} was present on the screen before we launched anything!".format(openorbisColor)
 
         machine.succeed("shadps4 /etc/openorbis-sample-packages/OpenOrbis-PNG-Sample/uroot/eboot.bin >&2 &")
diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 6427d688db7d..e83d24924c8e 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -88,6 +88,8 @@
       import shlex
       import json
 
+      from test_driver.errors import RequestedAssertionFailed
+
       q = shlex.quote
       NODE_GROUPS = ["nodes", "floating_nodes"]
 
@@ -121,16 +123,20 @@
 
 
       def wait_for_window(pattern):
-          def func(last_chance):
-              nodes = (node["name"] for node in walk(swaymsg(type="get_tree")))
-
-              if last_chance:
-                  nodes = list(nodes)
-                  machine.log(f"Last call! Current list of windows: {nodes}")
-
-              return any(pattern in name for name in nodes)
-
-          retry(func)
+          last_nodes = []
+
+          def func(_remaining):
+              nonlocal last_nodes
+              last_nodes = [
+                  node["name"] for node in walk(swaymsg(type="get_tree"))
+              ]
+              return any(pattern in name for name in last_nodes)
+
+          try:
+              retry(func)
+          except RequestedAssertionFailed:
+              machine.log(f"Timed out. Last list of windows: {last_nodes}")
+              raise
 
       start_all()
       machine.wait_for_unit("multi-user.target")
diff --git a/nixos/tests/swayfx.nix b/nixos/tests/swayfx.nix
index a8f0bd7378dd..4d1fd4d6d782 100644
--- a/nixos/tests/swayfx.nix
+++ b/nixos/tests/swayfx.nix
@@ -90,6 +90,8 @@
       import shlex
       import json
 
+      from test_driver.errors import RequestedAssertionFailed
+
       q = shlex.quote
       NODE_GROUPS = ["nodes", "floating_nodes"]
 
@@ -123,16 +125,20 @@
 
 
       def wait_for_window(pattern):
-          def func(last_chance):
-              nodes = (node["name"] for node in walk(swaymsg(type="get_tree")))
-
-              if last_chance:
-                  nodes = list(nodes)
-                  machine.log(f"Last call! Current list of windows: {nodes}")
-
-              return any(pattern in name for name in nodes)
-
-          retry(func)
+          last_nodes = []
+
+          def func(_remaining):
+              nonlocal last_nodes
+              last_nodes = [
+                  node["name"] for node in walk(swaymsg(type="get_tree"))
+              ]
+              return any(pattern in name for name in last_nodes)
+
+          try:
+              retry(func)
+          except RequestedAssertionFailed:
+              machine.log(f"Timed out. Last list of windows: {last_nodes}")
+              raise
 
       start_all()
       machine.wait_for_unit("multi-user.target")
diff --git a/nixos/tests/sx.nix b/nixos/tests/sx.nix
index ced01a2697a9..278f03522f7d 100644
--- a/nixos/tests/sx.nix
+++ b/nixos/tests/sx.nix
@@ -46,7 +46,7 @@
       machine.wait_for_file(xauthority)
       machine.succeed(f"xauth merge {xauthority}")
 
-      def icewm_is_visible(_last_try: bool) -> bool:
+      def icewm_is_visible(_remaining: float | None) -> bool:
           # sx will set DISPLAY as the TTY number we started, in this case
           # TTY1:
           # https://github.com/Earnestly/sx/blob/master/sx#L41.
diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index e0913974b86d..820c26465a25 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -196,7 +196,7 @@ mapAttrs (
           import subprocess
 
 
-          def check_for_pink(final=False) -> bool:
+          def check_for_pink(_remaining: float | None = None) -> bool:
               with tempfile.NamedTemporaryFile() as tmpin:
                   machine.send_monitor_command("screendump {}".format(tmpin.name))
 
