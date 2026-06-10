From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/tests/languagetool: refactor
Date: Wed, 10 Jun 2026 11:54:08 +0000
Message-ID: <530324.patch.e39b66e5bc3d@nixpkgs.nixlore.dev>
In-Reply-To: <530324@nixpkgs.nixlore.dev>
References: <530324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530324/commits/e39b66e5bc3d8d264bd87fffe793a7a53c9ef7ba
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the Qemu VM with a systemd-nspawn container.
---
 nixos/tests/languagetool.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/languagetool.nix b/nixos/tests/languagetool.nix
index bbd6f3bf97c3..401922403446 100644
--- a/nixos/tests/languagetool.nix
+++ b/nixos/tests/languagetool.nix
@@ -1,19 +1,15 @@
-{ pkgs, lib, ... }:
+{ lib, ... }:
 let
   port = 8082;
 in
 {
   name = "languagetool";
-  meta = with lib.maintainers; {
-    maintainers = [ fbeffa ];
-  };
+  meta.maintainers = [ lib.maintainers.fbeffa ];
 
-  nodes.machine =
-    { ... }:
-    {
-      services.languagetool.enable = true;
-      services.languagetool.port = port;
-    };
+  containers.machine.services.languagetool = {
+    enable = true;
+    inherit port;
+  };
 
   testScript = ''
     machine.start()
