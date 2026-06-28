From: "Martin Fischer" <martin@push-f.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/printers: fix empty value handling in ensurePrinters
Date: Sun, 28 Jun 2026 09:03:54 +0000
Message-ID: <536237.patch.d0e302d6c7a0@nixpkgs.nixlore.dev>
In-Reply-To: <536237@nixpkgs.nixlore.dev>
References: <536237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536237/commits/d0e302d6c7a03b095b1c637dd6c1ed9c0a4b7ba7
X-GitHub-Login: not-my-profile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

E.g. this configuration:

    hardware.printers.ensurePrinters = [
      {
        name = "test";
        deviceUri = "ipp://somewhere";
        location = "";
        model = "everywhere";
      }
    ];

Resulted in the following command being generated:

    /nix/store/...-cups-2.4.19/bin/lpadmin -L -meverywhere -ptest -vipp://somewhere -E

Note the missing '' after -L which then caused /etc/cups/printers.conf to contain:

    Info test
    Location -meverywhere
    DeviceURI ipp://somewhere

This bug was introduced in 1f4c50ab8116b151fb9a007b2dbf46decd7a1483 with the
change from the (now deprecated) toGNUCommandLineShell to toCommandLineShellGNU.

Assisted-by: pi (OpenAI gpt-5.5)
---
 nixos/modules/hardware/printers.nix | 12 +++++++++---
 nixos/tests/printing.nix            |  5 +++++
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index f24ca2c358f4..ce63a9a98980 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -298,6 +298,14 @@ in
           lpadmin =
             args:
             let
+              toLpadminArgs =
+                # Not using toCommandLineShellGNU since it omits empty strings for short options.
+                lib.cli.toCommandLineShell (optionName: {
+                  option = "-${optionName}";
+                  sep = null;
+                  explicitBool = false;
+                });
+
               # -d, -p and -x are subcommands that must be specified at the start.
               argsDpx = lib.intersectAttrs {
                 d = true;
@@ -310,9 +318,7 @@ in
                 "x"
               ];
             in
-            "lpadmin ${lib.cli.toCommandLineShellGNU { } argsDpx} ${
-              lib.cli.toCommandLineShellGNU { } argsWoDpx
-            }";
+            "lpadmin ${toLpadminArgs argsDpx} ${toLpadminArgs argsWoDpx}";
 
         in
         ''
diff --git a/nixos/tests/printing.nix b/nixos/tests/printing.nix
index 1a66bc179773..b03982434fb1 100644
--- a/nixos/tests/printing.nix
+++ b/nixos/tests/printing.nix
@@ -55,6 +55,7 @@ in
         {
           name = "DeskjetRemote";
           deviceUri = "ipp://server/printers/DeskjetLocal";
+          location = "";
           model = "drv:///sample.drv/deskjet.ppd";
         }
         {
@@ -95,6 +96,10 @@ in
 
     client.wait_until_succeeds("journalctl -u cups.service --grep 'CUPS provisioning complete'")
 
+    with subtest("Empty printer options are handled correctly"):
+        client.wait_for_file("/etc/cups/printers.conf")
+        client.fail("grep -F 'Location -mdrv://' /etc/cups/printers.conf")
+
     with subtest("UNIX socket is used for connections"):
         assert "/var/run/cups/cups.sock" in client.succeed("lpstat -H")
 
