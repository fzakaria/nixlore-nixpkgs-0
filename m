From: =?utf-8?q?Kier=C3=A1n_Meinhardt?= <kieran.meinhardt@applicative.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/82] nixos/test-driver: use systemd container interface for SSH backdoor
Date: Thu, 19 Mar 2026 06:10:23 +0000
Message-ID: <501226.patch.8e0487c5a389@nixpkgs.nixlore.dev>
In-Reply-To: <501226@nixpkgs.nixlore.dev>
References: <501226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501226/commits/8e0487c5a389a30916b777c013ca5a3df07d49d8
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/test_driver/machine/__init__.py        | 18 ++++--------------
 nixos/lib/testing/run.nix                      |  1 +
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 3fe18676dabf..e78d9af4567a 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1,6 +1,5 @@
 import base64
 import io
-import json
 import os
 import platform
 import queue
@@ -1422,19 +1421,10 @@ class NspawnMachine(BaseMachine):
         self.pid = None
 
     def ssh_backdoor_command(self, index: int) -> str:
-        # get IP from `ip addr` inside the container:
-        ip_status, ip_output = self._execute("ip -j addr show")
-        assert ip_status == 0, "Failed to get IP addresses from container"
-        ip_output_data = json.loads(ip_output)
-        ip_addresses = [
-            addr_info.get("local")
-            for iface in ip_output_data
-            if iface.get("ifname") != "lo"
-            for addr_info in iface.get("addr_info", [])
-            if addr_info.get("family") == "inet"
-        ]
-
-        return "\n".join(f"ssh -o User=root {addr}" for addr in ip_addresses)
+        # documented in systemd-ssh-generator(8) and https://systemd.io/CONTAINER_INTERFACE/
+        socket_path = f"/run/systemd/nspawn/unix-export/{self.name}/ssh"
+        proxy_cmd = f"socat - UNIX-CLIENT:{socket_path}"
+        return f'ssh -o User=root -o ProxyCommand="{proxy_cmd}" bash'
 
     def release(self) -> None:
         if self.pid is None:
diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
index 0eefb1b0e38d..646832f71e62 100644
--- a/nixos/lib/testing/run.nix
+++ b/nixos/lib/testing/run.nix
@@ -105,6 +105,7 @@ in
         nativeBuildInputs = lib.optionals config.enableDebugHook [
           hostPkgs.openssh
           hostPkgs.inetutils
+          hostPkgs.socat # to allow SSH backdoor connections for systemd-nspawn containers
         ];
 
         buildCommand = ''
