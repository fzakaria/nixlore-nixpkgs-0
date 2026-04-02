From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/77] nixos/test-driver: provide machines, machines_qemu, machines_nspawn to testScript
Date: Thu, 02 Apr 2026 13:19:06 +0000
Message-ID: <506019.patch.ccdcdd7cb6d7@nixpkgs.nixlore.dev>
In-Reply-To: <506019@nixpkgs.nixlore.dev>
References: <506019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506019/commits/ccdcdd7cb6d70c998805f7bf0841328c6b346902
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/driver.py | 1 +
 nixos/lib/test-script-prepend.py                | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 8cbcb052be49..a457f7ed1be3 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -228,6 +228,7 @@ class Driver:
         general_symbols = dict(
             start_all=self.start_all,
             test_script=self.test_script,
+            machines=self.machines,
             machines_qemu=self.machines_qemu,
             machines_nspawn=self.machines_nspawn,
             vlans=self.vlans,
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index b9a12d5f2f54..d4b6d612e410 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -45,6 +45,8 @@ subtest: Callable[[str], ContextManager[None]]
 retry: RetryProtocol
 test_script: Callable[[], None]
 machines: List[BaseMachine]
+machines_qemu: List[QemuMachine]
+machines_nspawn: List[NspawnMachine]
 vlans: List[VLan]
 driver: Driver
 log: AbstractLogger
