From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus: 6.22.0 -> 6.23.0, incus-lts: 6.0.6 -> 6.0.6-unstable-2026-03-27
Date: Sat, 28 Mar 2026 04:01:00 +0000
Message-ID: <504279.c4146759321@nixpkgs.nixlore.dev>
In-Reply-To: <504279@nixpkgs.nixlore.dev>
References: <504279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504279#issuecomment-4146759321
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied this patch and was able to pass both latest and lts test suites.

```diff
diff --git i/nixos/lib/test-driver/src/test_driver/driver.py w/nixos/lib/test-driver/src/test_driver/driver.py
index 8cbcb052be49..2237d889a68e 100644
--- i/nixos/lib/test-driver/src/test_driver/driver.py
+++ w/nixos/lib/test-driver/src/test_driver/driver.py
@@ -243,6 +243,7 @@ class Driver:
             serial_stdout_on=self.serial_stdout_on,
             polling_condition=self.polling_condition,
             BaseMachine=BaseMachine,  # for typing
+            QemuMachine=QemuMachine,
             t=AssertionTester(),
             debug=self.debug,
         )
diff --git i/nixos/tests/incus/incus_machine.py w/nixos/tests/incus/incus_machine.py
index c25a7804b871..eeeb0bdecf4c 100644
--- i/nixos/tests/incus/incus_machine.py
+++ w/nixos/tests/incus/incus_machine.py
@@ -1,7 +1,7 @@
 import json


-class IncusHost(Machine):
+class IncusHost(QemuMachine):
     def __init__(self, base):
         with subtest("Wait for startup"):
             base.wait_for_unit("incus.service")
```

I don't want to target staging-nixos just for tests, and this has critical security fixes.
