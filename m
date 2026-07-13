From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.haproxy: use containers and subprocess
Date: Mon, 13 Jul 2026 11:25:13 +0000
Message-ID: <541402.patch.b49ad5de7e12@nixpkgs.nixlore.dev>
In-Reply-To: <541402@nixpkgs.nixlore.dev>
References: <541402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541402/commits/b49ad5de7e12a573771d8ad67bd4b895dfb4bd26
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/haproxy.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/haproxy.nix b/nixos/tests/haproxy.nix
index 107010528737..74dab1b0176a 100644
--- a/nixos/tests/haproxy.nix
+++ b/nixos/tests/haproxy.nix
@@ -1,7 +1,7 @@
 { lib, hostPkgs, ... }:
 {
   name = "haproxy";
-  nodes = {
+  containers = {
     server =
       { pkgs, ... }:
       {
@@ -69,14 +69,12 @@
       };
   };
   testScript = ''
-    import os
+    import subprocess
 
     # Helpers
     def cmd(command):
       print(f"+{command}")
-      r = os.system(command)
-      if r != 0:
-        raise Exception(f"Command {command} failed with exit code {r}")
+      return subprocess.run(command, shell=True, check=True)
 
     def openssl(command):
       cmd(f"${lib.getExe hostPkgs.openssl} {command}")
