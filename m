From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/35] nixos/test-driver: fix deprecation behavior
Date: Sun, 09 Aug 2026 22:49:21 +0000
Message-ID: <550929.patch.d9befc64842c@nixpkgs.nixlore.dev>
In-Reply-To: <550929@nixpkgs.nixlore.dev>
References: <550929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550929/commits/d9befc64842c175aa5165fae44fb18eeb3c700ac
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a lot of changes in the style of

    def foo(
      self,
      new: dt.timedelta | None = None,
      old: float | None = None,
    )

which is OK for cases where the API is used as

    foo(old=23.5)

however for named arguments that actually falls short in the `ty`-stage:

    foo(23.5)

As a workaround I flipped the order of old/new and changed the type of
`old` to accept both a timedelta and the old type, i.e.

    def foo(
      self,
      old: float | dt.timedelta | None = None,
      new: dt.timedelta | None = None,
    )

and only give a deprecation warning if `old` is not of type `dt.timedelta | None`.

That way, both

    foo(old=23.5)
    foo(23.5)

are still accepted, at the same time, both

    foo(new=timedelta(...))
    foo(timedelta(...))

are OK.
---
 .../lib/test-driver/src/test_driver/driver.py | 18 +++++++++--------
 .../src/test_driver/machine/__init__.py       | 20 +++++++++++--------
 nixos/lib/test-script-prepend.py              |  6 +++---
 .../nixos-test-driver/console-timeout.nix     |  4 +++-
 4 files changed, 28 insertions(+), 20 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 48ccae7c3c63..a3891313b817 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -530,8 +530,8 @@ class Driver:
         self,
         fun_: Callable | None = None,
         *,
+        seconds_interval: float | dt.timedelta | None = None,
         interval: dt.timedelta | None = None,
-        seconds_interval: float | None = None,
         description: str | None = None,
     ) -> Callable[[Callable], AbstractContextManager] | AbstractContextManager:
         driver = self
@@ -541,9 +541,10 @@ class Driver:
                 raise TypeError(
                     "polling_condition() got both 'interval' and 'seconds_interval' arguments. Pass only 'interval'"
                 )
-            warnings.warn(
-                "polling_condition(): The 'seconds_interval' argument is deprecated. Use 'interval' instead.",
-            )
+            if not isinstance(seconds_interval, dt.timedelta):
+                warnings.warn(
+                    "polling_condition(): The 'seconds_interval' argument is deprecated. Use 'interval' instead.",
+                )
             interval = as_timedelta(seconds_interval)
 
         if interval is None:
@@ -567,17 +568,18 @@ class Driver:
 
             def wait(
                 self,
+                timeout_seconds: int | dt.timedelta | None = None,
                 timeout: dt.timedelta | None = None,
-                timeout_seconds: int | None = None,
             ) -> None:
                 if timeout_seconds is not None:
                     if timeout is not None:
                         raise TypeError(
                             "wait() got both 'timeout' and 'timeout_seconds' arguments. Pass only 'timeout'"
                         )
-                    warnings.warn(
-                        "wait(): The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.",
-                    )
+                    if not isinstance(timeout_seconds, dt.timedelta):
+                        warnings.warn(
+                            "wait(): The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.",
+                        )
                     timeout = as_timedelta(timeout_seconds)
 
                 if timeout is None:
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 1ad13795e43d..b215b0f02b00 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -108,8 +108,8 @@ def make_command(args: list) -> str:
 
 def retry(
     fn: Callable,
+    timeout_seconds: int | dt.timedelta | None = None,
     timeout: dt.timedelta | None = None,
-    timeout_seconds: int | None = None,
 ) -> None:
     """Call the given function repeatedly, with a one second interval between
     retries, until it returns True or a timeout is reached.
@@ -124,9 +124,10 @@ def retry(
             raise TypeError(
                 "retry() got both 'timeout' and 'timeout_seconds' arguments. Pass only 'timeout'"
             )
-        warnings.warn(
-            "retry(): The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.",
-        )
+        if not isinstance(timeout_seconds, dt.timedelta):
+            warnings.warn(
+                "retry(): The 'timeout_seconds' argument is deprecated. Use 'timeout' instead.",
+            )
         timeout = as_timedelta(timeout_seconds)
 
     if timeout is None:
@@ -559,16 +560,19 @@ class BaseMachine(ABC):
             return output
 
     def sleep(
-        self, duration: dt.timedelta | None = None, secs: int | None = None
+        self,
+        secs: dt.timedelta | int | None = None,
+        duration: dt.timedelta | None = None,
     ) -> None:
         if secs is not None:
             if duration is not None:
                 raise TypeError(
                     "sleep() got both 'duration' and 'secs'. Pass only 'duration'"
                 )
-            warnings.warn(
-                "sleep(): The 'secs' argument is deprecated. Use 'duration' instead.",
-            )
+            if not isinstance(secs, dt.timedelta):
+                warnings.warn(
+                    "sleep(): The 'secs' argument is deprecated. Use 'duration' instead.",
+                )
             duration = as_timedelta(secs)
 
         if duration is None:
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index c9792558f4bd..cc72a008b826 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -35,8 +35,8 @@ class PollingConditionProtocol(Protocol):
         self,
         fun_: Callable | None = None,
         *,
+        seconds_interval: dt.timedelta | float | None = None,
         interval: dt.timedelta | None = None,
-        seconds_interval: float | None = None,
         description: str | None = None,
     ) -> Union[Callable[[Callable], ContextManager], ContextManager]:
         raise Exception("This is just type information for the Nix test driver")
@@ -102,8 +102,8 @@ log: AbstractLogger = CompositeLogger([])
 def polling_condition(
     fun_: Callable | None = None,
     *,
+    seconds_interval: float | dt.timedelta | None = None,
     interval: dt.timedelta | None = None,
-    seconds_interval: float | None = None,
     description: str | None = None,
 ):
     pass
@@ -111,8 +111,8 @@ def polling_condition(
 
 def retry(
     fn: Callable,
+    timeout_seconds: int | dt.timedelta | None = None,
     timeout: dt.timedelta | None = None,
-    timeout_seconds: int | None = None,
 ) -> None:
     pass
 
diff --git a/nixos/tests/nixos-test-driver/console-timeout.nix b/nixos/tests/nixos-test-driver/console-timeout.nix
index 504f4504bf9d..3ce5f6abebf7 100644
--- a/nixos/tests/nixos-test-driver/console-timeout.nix
+++ b/nixos/tests/nixos-test-driver/console-timeout.nix
@@ -16,11 +16,13 @@
   };
 
   testScript = ''
+    from datetime import timedelta
+
     machine.start()
     machine.wait_for_unit("multi-user.target")
 
     machine.systemctl("start generate-output")
     machine.wait_for_console_text("match that")
-    machine.wait_for_console_text("match this", timeout=10)
+    machine.wait_for_console_text("match this", timeout=timedelta(seconds=10))
   '';
 }
