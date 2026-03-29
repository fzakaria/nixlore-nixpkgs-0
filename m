From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/test-driver: fix create_machine return type
Date: Sun, 29 Mar 2026 07:37:08 +0000
Message-ID: <504626.patch.5fd1a7194ede@nixpkgs.nixlore.dev>
In-Reply-To: <504626@nixpkgs.nixlore.dev>
References: <504626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504626/commits/5fd1a7194edef843c2df3b3451c41169326dcaf1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This always returns a QemuMachine, which may need to have
QEMU-specific methods called on it.

Fixes: 23f1e6370d1e ("nixos/test-driver: add support for nspawn containers")
Fixes: 799cafcc2338 ("nixos/test-driver: refactor Machine to BaseMachine and QemuMachine")
---
 nixos/lib/test-driver/src/test_driver/driver.py | 2 +-
 nixos/lib/test-script-prepend.py                | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
index 8cbcb052be49..dacdfd015e10 100644
--- a/nixos/lib/test-driver/src/test_driver/driver.py
+++ b/nixos/lib/test-driver/src/test_driver/driver.py
@@ -369,7 +369,7 @@ class Driver:
         *,
         name: str | None = None,
         keep_machine_state: bool = False,
-    ) -> BaseMachine:
+    ) -> QemuMachine:
         """
         Create a `QemuMachine`. This currently only supports qemu "nodes", not containers.
         """
diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index b9a12d5f2f54..dd9861f04441 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -36,7 +36,7 @@ class CreateMachineProtocol(Protocol):
         name: Optional[str] = None,
         keep_machine_state: bool = False,
         **kwargs: Any, # to allow usage of deprecated keep_vm_state
-    ) -> BaseMachine:
+    ) -> QemuMachine:
         raise Exception("This is just type information for the Nix test driver")
 
 
