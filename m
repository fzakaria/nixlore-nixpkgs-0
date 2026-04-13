From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] nixosTests.scion-freestanding-deployment: Fix machine type assumption
Date: Mon, 13 Apr 2026 16:18:24 +0000
Message-ID: <509615.patch.18eae4ef102c@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615/commits/18eae4ef102cbb6143ef0ac3729c27ca331c0b1e
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tests/scion/freestanding-deployment/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
index 7c09c42e8f2c..f90ec65cc9cd 100644
--- a/nixos/tests/scion/freestanding-deployment/default.nix
+++ b/nixos/tests/scion/freestanding-deployment/default.nix
@@ -140,28 +140,27 @@ in
     in
     # python
     ''
-      # List of AS instances
-      machines = [scion01, scion02, scion03, scion04, scion05]
+      vms = [scion01, scion02, scion03, scion04, scion05]
 
       # Functions to avoid many for loops
       def start(allow_reboot=False):
-          for i in machines:
+          for i in vms:
               i.start(allow_reboot=allow_reboot)
 
       def wait_for_unit(service_name):
-          for i in machines:
+          for i in vms:
               i.wait_for_unit(service_name)
 
       def succeed(command):
-          for i in machines:
+          for i in vms:
               i.succeed(command)
 
       def reboot():
-          for i in machines:
+          for i in vms:
               i.reboot()
 
       def crash():
-          for i in machines:
+          for i in vms:
               i.crash()
 
       # Start all machines, allowing reboot for later
