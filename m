From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/test-driver: add option to disable all serial output
Date: Mon, 13 Apr 2026 09:36:28 +0000
Message-ID: <509496.patch.5d1137baf906@nixpkgs.nixlore.dev>
In-Reply-To: <509496@nixpkgs.nixlore.dev>
References: <509496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509496/commits/5d1137baf9068f6eabf06965d8c6dc92ca647cf4
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/src/test_driver/__init__.py | 9 +++++++++
 nixos/lib/testing/driver.nix                      | 8 ++++++++
 2 files changed, 17 insertions(+)

diff --git a/nixos/lib/test-driver/src/test_driver/__init__.py b/nixos/lib/test-driver/src/test_driver/__init__.py
index 3c703dc08ba2..3d896b03d28b 100644
--- a/nixos/lib/test-driver/src/test_driver/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/__init__.py
@@ -159,6 +159,12 @@ def main() -> None:
         envvar="logLevel",
         help="Set the log level (info, warning, error)",
     )
+    arg_parser.add_argument(
+        "--serial-output",
+        action=argparse.BooleanOptionalAction,
+        default=True,
+        help="Display serial console output from virtual machines",
+    )
 
     args = arg_parser.parse_args()
 
@@ -185,6 +191,9 @@ def main() -> None:
         }
         logger.set_log_level(log_level_map[args.log_level])
 
+    if not args.serial_output:
+        logger.print_serial_logs(False)
+
     if not args.keep_machine_state:
         logger.info(
             "Machine state will be reset. To keep it, pass --keep-machine-state"
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index d5638718dda7..3abab023b4ca 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -120,6 +120,7 @@ let
           --set globalTimeout "${toString config.globalTimeout}" \
           --set vlans '${toString vlans}' \
           --set logLevel "${config.logLevel}" \
+          ${lib.optionalString (!config.serialOutput) "--add-flags --no-serial-output"} \
           ${lib.escapeShellArgs (
             lib.concatMap (arg: [
               "--add-flags"
@@ -231,6 +232,13 @@ in
       default = "info";
       example = "warning";
     };
+
+    serialOutput = mkOption {
+      description = "Whether to display serial console output from virtual machines.";
+      type = types.bool;
+      default = true;
+      example = false;
+    };
   };
 
   config = {
