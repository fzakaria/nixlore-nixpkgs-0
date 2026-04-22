From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/test-driver: move socket control folder assertion
Date: Wed, 22 Apr 2026 06:01:22 +0000
Message-ID: <512268.patch.35cdabb85e9f@nixpkgs.nixlore.dev>
In-Reply-To: <512268@nixpkgs.nixlore.dev>
References: <512268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512268/commits/35cdabb85e9f9578157dcaaceced6a482445c2a2
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This just moves the thing that should create the `ctl` folder
(`vde_switch`) next to the assertion that it actually created it.
---
 nixos/lib/test-driver/src/test_driver/vlan.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/vlan.py b/nixos/lib/test-driver/src/test_driver/vlan.py
index 12249f0be304..fcb1e06a4912 100644
--- a/nixos/lib/test-driver/src/test_driver/vlan.py
+++ b/nixos/lib/test-driver/src/test_driver/vlan.py
@@ -127,6 +127,8 @@ class VLan:
             if "1000 Success" in line:
                 break
 
+        assert (self.socket_dir / "ctl").exists(), "cannot start vde_switch"
+
         self._stdout_thread = threading.Thread(
             target=self._log_stream,
             args=(self.process.stdout, f"vde_switch[{self.nr}]"),
@@ -152,8 +154,6 @@ class VLan:
         )
         self._plug_stdout_thread.start()
 
-        assert (self.socket_dir / "ctl").exists(), "cannot start vde_switch"
-
         self.logger.debug(f"running vlan (pid {self.pid}; ctl {self.socket_dir})")
 
     def stop(self) -> None:
