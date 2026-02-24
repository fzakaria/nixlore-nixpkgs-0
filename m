From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/lauti: switch to lauti module
Date: Tue, 24 Feb 2026 21:45:41 +0000
Message-ID: <493803.patch.5061223ddcd8@nixpkgs.nixlore.dev>
In-Reply-To: <493803@nixpkgs.nixlore.dev>
References: <493803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493803/commits/5061223ddcd8d9ca7691675c970496b3fdf33f6b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lauti.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/lauti.nix b/nixos/tests/lauti.nix
index 11e1158456f1..6e0dc2d1de67 100644
--- a/nixos/tests/lauti.nix
+++ b/nixos/tests/lauti.nix
@@ -5,20 +5,20 @@
 }:
 
 {
-  name = "eintopf";
+  name = "lauti";
   meta.maintainers = with lib.maintainers; [ onny ];
 
   nodes = {
-    eintopf = {
-      services.eintopf.enable = true;
+    lauti = {
+      services.lauti.enable = true;
     };
   };
 
   testScript = ''
-    eintopf.start
-    eintopf.wait_for_unit("eintopf.service")
-    eintopf.wait_for_open_port(3333)
-    eintopf.succeed("curl -sSfL http://eintopf:3333 | grep 'No events available'")
+    lauti.start
+    lauti.wait_for_unit("lauti.service")
+    lauti.wait_for_open_port(3333)
+    lauti.succeed("curl -sSfL http://lauti:3333 | grep 'No events available'")
   '';
 
 }
