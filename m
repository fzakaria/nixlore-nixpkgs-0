From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests/cosmic: add test for polkit authentication
Date: Fri, 26 Jun 2026 12:16:39 +0000
Message-ID: <535620.patch.e28f220794c9@nixpkgs.nixlore.dev>
In-Reply-To: <535620@nixpkgs.nixlore.dev>
References: <535620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535620/commits/e28f220794c92f99421649b8549224349fbd7d57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5b01aec3e870763711f35ef365248ea0772588d1)
---
 nixos/tests/cosmic/default.nix    |  15 ++-
 nixos/tests/cosmic/test-script.py | 149 ++++++++++++++++++++++++++++++
 2 files changed, 162 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/cosmic/default.nix b/nixos/tests/cosmic/default.nix
index 671906f55b8c..3b6dce9f55a4 100644
--- a/nixos/tests/cosmic/default.nix
+++ b/nixos/tests/cosmic/default.nix
@@ -17,8 +17,7 @@ let
         --log-file-path ${logFilePath} \
         --cosmic-reader-pdf ${config.node.pkgs.empty-pdf} \
         --polkit-agent-helper-path ${config.node.pkgs.polkit.out}/lib/polkit-1/polkit-agent-helper-1 \
-        --root-user-password ${user.password} \
-        --ydotool-drv-store-path ${config.node.pkgs.ydotool}
+        --root-user-password ${user.password}
   '';
   cosmicTestDesktop = config.node.pkgs.makeDesktopItem {
     name = "cosmicTest";
@@ -57,7 +56,19 @@ in
       user = user.name;
     };
 
+    users.users = {
+      alice.extraGroups = [
+        "uinput" # for ydotoold
+      ];
+
+      root.password = user.password;
+      root.hashedPasswordFile = lib.mkForce null;
+    };
+
+    hardware.uinput.enable = true;
+
     environment.systemPackages = with config.node.pkgs; [
+      ydotool
       cosmicTest
       cosmicTestAutostartItem
 
diff --git a/nixos/tests/cosmic/test-script.py b/nixos/tests/cosmic/test-script.py
index be87c1088859..07377fa95fac 100644
--- a/nixos/tests/cosmic/test-script.py
+++ b/nixos/tests/cosmic/test-script.py
@@ -1,6 +1,7 @@
 #!/usr/bin/env python3
 import argparse
 import logging
+import os
 import pathlib
 import subprocess
 import time
@@ -20,10 +21,38 @@ def parse_cli_args() -> argparse.Namespace:
         type=str,
         help="The PDF that the `cosmic-reader` should open for testing",
     )
+    parser.add_argument(
+        "--polkit-agent-helper-path",
+        required=True,
+        type=str,
+        help="The path to the polkit agent helper (`${pkgs.polkit.out}/lib/polkit-1/polkit-agent-helper-1`)",
+    )
+    parser.add_argument(
+        "--root-user-password", required=True, type=str, help="The root user's password"
+    )
     args = parser.parse_args()
     return args
 
 
+def start_ydotool_daemon() -> tuple[str, subprocess.Popen]:
+    """
+    The ydotool requires a daemon to be running.
+    """
+    xdg_runtime_dir = os.getenv("XDG_RUNTIME_DIR") or f"/run/user/{os.getuid()}"
+    ydotool_daemon_socket_path = f"{xdg_runtime_dir}/.ydotool_socket"
+    ydotool_daemon_process = subprocess.Popen(
+        [
+            "ydotoold",
+            "--socket-path",
+            ydotool_daemon_socket_path,
+            "--mouse-off",
+        ],
+        stdout=subprocess.DEVNULL,
+        stderr=subprocess.DEVNULL,
+    )
+    return ydotool_daemon_socket_path, ydotool_daemon_process
+
+
 def wait_for_cosmic_de_readiness() -> None:
     """
     Wait for the COSMIC DE to be ready, before running the tests. This
@@ -56,6 +85,121 @@ def wait_for_cosmic_de_readiness() -> None:
     return
 
 
+def perform_polkit_authentication_test(
+    cli_args: argparse.Namespace,
+    ydotool_daemon_socket_path: str,
+    ydotool_daemon_process: subprocess.Popen,
+) -> None:
+    """
+    1. Run `pkexec` as a background process that produces a specific
+       output to stdout upon successful completion.
+    2. Wait unil it has been confimred that `cosmic-osd` has created
+       a pop-up requesting the root user's password.
+    3. Use ydotool to type the root user's password in the pop-up
+       prompt.
+    4. Ensure that the the `pkexec` background process' stdout matches
+       the output that we expect.
+
+    Any breakage in this flow is considered a failure of the polkit
+    authenticaion test.
+    """
+    logging.info("=" * 80)
+    logging.info("Performing polkit authentication test")
+
+    polkit_test_passed = False
+    polkit_test_command = [
+        "pkexec",
+        "--disable-internal-agent",
+        "bash",
+        "-c",
+        "echo -n 'polkit test was successful'",
+    ]
+    logging.info(f"Running: {polkit_test_command}")
+    polkit_test_process = subprocess.Popen(
+        polkit_test_command,
+        stdout=subprocess.PIPE,
+        stderr=subprocess.PIPE,
+        text=True,
+    )
+
+    polkit_popup_deadline = time.monotonic() + 60
+    pop_up_msg = "the pop-up for polkit password authentication"
+    encountered_polkit_authentication_popup = False
+    while time.monotonic() < polkit_popup_deadline:
+        polkit_popup_check_process = subprocess.run(
+            [
+                "pgrep",
+                "-afx",
+                f"{cli_args.polkit_agent_helper_path} --socket-activated",
+            ],
+            check=False,
+        )
+        if polkit_popup_check_process.returncode == 0:
+            encountered_polkit_authentication_popup = True
+            logging.info(f"Noticed {pop_up_msg}")
+            if ydotool_daemon_process.poll() is None:
+                # The polkit-agent-helper process exists, but that
+                # doesn't necessarily mean that the pop-up is
+                # **rendered** and ready to accept the password. So we
+                # sleep for a few seconds.
+                time.sleep(20)
+                ydotool_process = subprocess.run(
+                    [
+                        "ydotool",
+                        "type",
+                        "--key-delay=500",
+                        f"{cli_args.root_user_password}\n",
+                    ],
+                    env={
+                        **os.environ.copy(),
+                        "YDOTOOL_SOCKET": ydotool_daemon_socket_path,
+                    },
+                    check=False,
+                )
+                ydotool_msg = (
+                    "the root user's password in the pop-up for polkit authentication"
+                )
+                if ydotool_process.returncode == 0:
+                    logging.info(f"ydotool typed {ydotool_msg}")
+                else:
+                    logging.error(f"ydotool did not type {ydotool_msg}")
+            else:
+                logging.error(
+                    "The ydotool daemon exited for some reason before it could be used"
+                )
+            break
+        time.sleep(1)
+    if not encountered_polkit_authentication_popup:
+        logging.error(f"Did not notice {pop_up_msg}")
+
+    polkit_test_process_stdout = ""
+    polkit_test_process_stderr = ""
+    try:
+        polkit_test_process_stdout, polkit_test_process_stderr = (
+            polkit_test_process.communicate(timeout=45)
+        )
+    except subprocess.TimeoutExpired:
+        polkit_test_process.kill()
+        polkit_test_process_stdout, polkit_test_process_stderr = (
+            polkit_test_process.communicate()
+        )
+
+    logging.info(f"polkit stdout: '{polkit_test_process_stdout}'")
+    logging.info(f"polkit stderr: '{polkit_test_process_stderr}'")
+
+    if polkit_test_process_stdout:
+        logging.info(f"pkexec command stdout: {polkit_test_process_stdout}")
+        polkit_test_passed = "polkit test was successful" in polkit_test_process_stdout
+    else:
+        logging.warning("Could not capture stdout from the polkit test command")
+
+    if polkit_test_passed:
+        logging.info("The polkit authentication test passed")
+    else:
+        logging.error("The polkit authentication test failed")
+    return
+
+
 def perform_gui_application_test(cli_args: argparse.Namespace) -> None:
     """
     1. Start one GUI application as a background process.
@@ -152,10 +296,15 @@ def main() -> None:
     logging.Formatter.converter = time.gmtime
     logging.info(f"Logging to '{cli_args.log_file_path}.log'")
 
+    ydotool_daemon_socket_path, ydotool_daemon_process = start_ydotool_daemon()
+
     # Wait for the DE to be ready
     wait_for_cosmic_de_readiness()
 
     # tests go here
+    perform_polkit_authentication_test(
+        cli_args, ydotool_daemon_socket_path, ydotool_daemon_process
+    )
     perform_gui_application_test(cli_args)
 
     pathlib.Path(f"{cli_args.log_file_path}.done").touch()
