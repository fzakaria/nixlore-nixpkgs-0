From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/printing: provision some more items
Date: Wed, 02 Sep 2026 03:05:30 +0000
Message-ID: <558981.patch.1122c04883cd@nixpkgs.nixlore.dev>
In-Reply-To: <558981@nixpkgs.nixlore.dev>
References: <558981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558981/commits/1122c04883cd71fe9a52f5186dad35ec4131c119
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the test cover more of our provision script, ensuring that
lines are properly concatenated, etc.
---
 nixos/tests/printing.nix | 31 +++++++++++++++++++++++++++++--
 1 file changed, 29 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index fbf761477885..1a66bc179773 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -50,14 +50,34 @@ in
       services.printing.enable = true;
       services.printing.startWhenNeeded = socket;
       services.printing.listenAddresses = lib.mkIf (!listenTcp) [ ];
-      # Add printer to the client as well, via IPP.
+      # Add printers to the client as well, via IPP.
       hardware.printers.ensurePrinters = [
         {
           name = "DeskjetRemote";
           deviceUri = "ipp://server/printers/DeskjetLocal";
           model = "drv:///sample.drv/deskjet.ppd";
         }
+        {
+          name = "DeskjetRemote2";
+          deviceUri = "ipp://server/printers/DeskjetLocal";
+          model = "drv:///sample.drv/deskjet.ppd";
+        }
       ];
+      hardware.printers.ensureClasses = {
+        Basement = {
+          description = "All the printers in my basement";
+          location = "Floor 0";
+          printers = [ "DeskjetRemote" ];
+        };
+        House = {
+          description = "All the printers in my house";
+          location = "Home";
+          printers = [
+            "DeskjetRemote"
+            "DeskjetRemote2"
+          ];
+        };
+      };
       hardware.printers.ensureDefaultPrinter = "DeskjetRemote";
     };
 
@@ -84,7 +104,14 @@ in
         server.fail(f"curl --fail --connect-timeout 2 http://{client.name}:631/")
 
     with subtest("LP status checks"):
-        assert "DeskjetRemote accepting requests" in client.succeed("lpstat -a")
+        lpstat = client.succeed("lpstat -a")
+        assert all([
+          "DeskjetRemote accepting requests" in lpstat,
+          "DeskjetRemote2 accepting requests" in lpstat,
+          "Basement accepting requests" in lpstat,
+          "House accepting requests" in lpstat,
+        ])
+
         assert "DeskjetLocal accepting requests" in client.succeed(
             f"lpstat -h {server.name}:631 -a"
         )
