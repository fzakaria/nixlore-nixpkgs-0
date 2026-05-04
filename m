From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/61] nixos/lib/nixos-test-script-prepend: fix `log` definition
Date: Mon, 04 May 2026 20:33:57 +0000
Message-ID: <516623.patch.3e075f434ab4@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/3e075f434ab4ab9d63b0cd654c5d83134d00ca43
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's an instance of AbstractLogger, not a function.
---
 nixos/lib/test-script-prepend.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-script-prepend.py b/nixos/lib/test-script-prepend.py
index 7d362479e460..39f193b21c5a 100644
--- a/nixos/lib/test-script-prepend.py
+++ b/nixos/lib/test-script-prepend.py
@@ -7,6 +7,7 @@ from unittest import TestCase
 
 from test_driver.debug import DebugAbstract, DebugNop
 from test_driver.driver import Driver
+from test_driver.logger import AbstractLogger, CompositeLogger
 from typing_extensions import Protocol
 
 from test_driver.machine import BaseMachine, NspawnMachine, QemuMachine
@@ -93,8 +94,7 @@ def join_all() -> None:
     return None
 
 
-def log(msg: str):
-    pass
+log: AbstractLogger = CompositeLogger([])
 
 
 def polling_condition(
