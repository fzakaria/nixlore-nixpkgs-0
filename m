From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] nixos/snmpd: fix `machine` usage deprecation
Date: Mon, 20 Apr 2026 20:15:55 +0000
Message-ID: <511859.patch.3c26854ed049@nixpkgs.nixlore.dev>
In-Reply-To: <511859@nixpkgs.nixlore.dev>
References: <511859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511859/commits/3c26854ed0492e0f03c4d70652a5085502587f90
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/snmpd.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/snmpd.nix b/nixos/tests/snmpd.nix
index 619c08426df9..044ab2be408c 100644
--- a/nixos/tests/snmpd.nix
+++ b/nixos/tests/snmpd.nix
@@ -17,8 +17,8 @@
 
   testScript = ''
     start_all();
-    machine.wait_for_unit("snmpd.service")
-    machine.succeed("snmpwalk -v 2c -c public localhost | grep SNMPv2-MIB::sysName.0");
+    snmpd.wait_for_unit("snmpd.service")
+    snmpd.succeed("snmpwalk -v 2c -c public localhost | grep SNMPv2-MIB::sysName.0");
   '';
 
 }
