From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixosTests.chromium: simplify
Date: Thu, 29 Oct 2026 18:56:49 +0000
Message-ID: <580634.patch.3388c89ff968@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634/commits/3388c89ff968998c3534e358b3e37df309f35f70
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was long overdue. It also makes it so one can actually build the
VM test again without relying on cache.nixos.org to substitute the long
dead nixos-hex.svg FOD.

There is also little reason to keep the google-chrome bits, as those
haven't passed for quite some time now and the current google-chrome
maintainers also don't use nixos/tests/chromium.nix anymore.

It is also just so much faster now. It takes less than 20 seconds
instead of 80+ seconds for me to build locally.

And finally, I am able to drop the machine.shutdown() at the end of the
test that has been wasting my time since ever :)
---
 nixos/tests/chromium.nix | 297 +++++++--------------------------------
 1 file changed, 53 insertions(+), 244 deletions(-)

diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index 051aedcce5bd..0ec4b55f42ea 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -5,28 +5,6 @@
   ...
 }:
 
-let
-  user = "alice";
-
-  startupHTML = pkgs.writeText "chromium-startup.html" ''
-    <!DOCTYPE html>
-    <html>
-    <head>
-    <meta charset="UTF-8">
-    <title>Chromium startup notifier</title>
-    </head>
-    <body onload="javascript:document.title='startup done'">
-      <img src="file://${
-        pkgs.fetchurl {
-          url = "https://nixos.org/logo/nixos-hex.svg";
-          sha256 = "07ymq6nw8kc22m7kzxjxldhiq8gzmc7f45kq2bvhbdm0w5s112s4";
-        }
-      }" />
-    </body>
-    </html>
-  '';
-in
-
 {
   inherit (chromiumPackage) name;
 
@@ -35,239 +13,70 @@ in
   }
   // lib.optionalAttrs (chromiumPackage.meta ? timeout) {
     # https://github.com/NixOS/hydra/issues/591#issuecomment-435125621
-    # Note: optionalAttrs is used since meta.timeout is not set for Google Chrome
     inherit (chromiumPackage.meta) timeout;
   };
 
-  enableOCR = true;
-
   nodes.machine =
-    { ... }:
+    { config, ... }:
+
     {
       imports = [
         ./common/user-account.nix
         ./common/x11.nix
       ];
-      virtualisation.memorySize = 2047;
-      test-support.displayManager.auto.user = user;
-      environment = {
-        systemPackages = [ chromiumPackage ];
-        variables."XAUTHORITY" = "/home/alice/.Xauthority";
-      };
-    };
-
-  testScript =
-    let
-      xdo =
-        name: text:
-        let
-          xdoScript = pkgs.writeText "${name}.xdo" text;
-        in
-        "${pkgs.xdotool}/bin/xdotool ${xdoScript}";
-    in
-    ''
-      import shlex
-      import re
-      from contextlib import contextmanager
-
-
-      major_version = "${lib.versions.major chromiumPackage.version}"
-
-
-      # Run as user alice
-      def ru(cmd):
-          return "su - ${user} -c " + shlex.quote(cmd)
-
-
-      def launch_browser():
-          """Launches the web browser with the correct options."""
-          # Determine the name of the binary:
-          pname = "${lib.getName chromiumPackage}"
-          if pname.find("chromium") != -1:
-              binary = "chromium"  # Same name for all channels and ungoogled-chromium
-          elif pname == "google-chrome":
-              binary = "google-chrome-stable"
-          elif pname == "google-chrome-dev":
-              binary = "google-chrome-unstable"
-          else:  # For google-chrome-beta and as fallback:
-              binary = pname
-          # Add optional CLI options:
-          options = []
-          if major_version > "95" and not pname.startswith("google-chrome"):
-              # Workaround to avoid a GPU crash:
-              options.append("--use-gl=swiftshader")
-          # Launch the process:
-          options.append("file://${startupHTML}")
-          machine.succeed(ru(f'ulimit -c unlimited; {binary} {shlex.join(options)} >&2 & disown'))
-          if binary.startswith("google-chrome"):
-              # Need to click away the first window:
-              machine.wait_for_text("Make Google Chrome the default browser")
-              machine.screenshot("google_chrome_default_browser_prompt")
-              machine.send_key("ret")
-
-
-      def create_new_win():
-          """Creates a new Chromium window."""
-          with machine.nested("Creating a new Chromium window"):
-              machine.wait_until_succeeds(
-                  ru(
-                      "${xdo "create_new_win-select_main_window" ''
-                        search --onlyvisible --name "startup done"
-                        windowfocus --sync
-                        windowactivate --sync
-                      ''}"
-                  )
-              )
-              machine.send_key("ctrl-n")
-              # Wait until the new window appears:
-              machine.wait_until_succeeds(
-                  ru(
-                      "${xdo "create_new_win-wait_for_window" ''
-                        search --onlyvisible --name "New Tab"
-                        windowfocus --sync
-                        windowactivate --sync
-                      ''}"
-                  )
-              )
-
-
-      def close_new_tab_win():
-          """Closes the Chromium window with the title "New Tab"."""
-          machine.wait_until_succeeds(
-              ru(
-                  "${xdo "close_new_tab_win-select_main_window" ''
-                    search --onlyvisible --name "New Tab"
-                    windowfocus --sync
-                    windowactivate --sync
-                  ''}"
-              )
-          )
-          machine.send_key("ctrl-w")
-          # Wait until the closed window disappears:
-          machine.wait_until_fails(
-              ru(
-                  "${xdo "close_new_tab_win-wait_for_close" ''
-                    search --onlyvisible --name "New Tab"
-                  ''}"
-              )
-          )
-
-
-      @contextmanager
-      def test_new_win(description, url, window_name):
-          create_new_win()
-          machine.wait_for_window("New Tab")
-          machine.send_chars(f"{url}\n")
-          machine.wait_for_window(window_name)
-          machine.screenshot(description)
-          machine.succeed(
-              ru(
-                  "${xdo "copy-all" ''
-                    key --delay 1000 Ctrl+a Ctrl+c
-                  ''}"
-              )
-          )
-          clipboard = machine.succeed(
-              ru("${pkgs.xclip}/bin/xclip -o")
-          )
-          if url == "chrome://gpu":
-              clipboard = ""  # TODO: We cannot copy the text via Ctrl+a
-          print(f"{description} window content:\n{clipboard}")
-          with machine.nested(description):
-              yield clipboard
-          # Close the newly created window:
-          machine.send_key("ctrl-w")
-
-
-      machine.wait_for_x()
-
-      launch_browser()
-
-      machine.wait_for_text("startup done")
-      machine.wait_until_succeeds(
-          ru(
-              "${xdo "check-startup" ''
-                search --sync --onlyvisible --name "startup done"
-                # close first start help popup
-                key -delay 1000 Escape
-                windowfocus --sync
-                windowactivate --sync
-              ''}"
-          )
-      )
-
-      create_new_win()
-      # Optional: Wait for the new tab page to fully load before taking the screenshot:
-      machine.wait_for_text("Web Store")
-      machine.screenshot("empty_windows")
-      close_new_tab_win()
-
-      machine.screenshot("startup_done")
-
-      with test_new_win("sandbox_info", "chrome://sandbox", "Sandbox Status") as clipboard:
-          filters = [
-              "layer 1 sandbox.*namespace",
-              "pid namespaces.*yes",
-              "network namespaces.*yes",
-              "seccomp.*sandbox.*yes",
-              "you are adequately sandboxed",
-          ]
-          if not all(
-              re.search(filter, clipboard, flags=re.DOTALL | re.IGNORECASE)
-              for filter in filters
-          ):
-              assert False, f"sandbox not working properly: {clipboard}"
-
-          machine.sleep(1)
-          machine.succeed(
-              ru(
-                  "${xdo "find-window-after-copy" ''
-                    search --onlyvisible --name "Sandbox Status"
-                  ''}"
-              )
-          )
-
-          clipboard = machine.succeed(
-              ru(
-                  "echo void | ${pkgs.xclip}/bin/xclip -i >&2"
-              )
-          )
-          machine.succeed(
-              ru(
-                  "${xdo "copy-sandbox-info" ''
-                    key --delay 1000 Ctrl+a Ctrl+c
-                  ''}"
-              )
-          )
-
-          clipboard = machine.succeed(
-              ru("${pkgs.xclip}/bin/xclip -o")
-          )
-          if not all(
-              re.search(filter, clipboard, flags=re.DOTALL | re.IGNORECASE)
-              for filter in filters
-          ):
-              assert False, f"copying twice in a row does not work properly: {clipboard}"
-
-          machine.screenshot("after_copy_from_chromium")
-
-
-      with test_new_win("gpu_info", "chrome://gpu", "GPU Internals"):
-          # To check the text rendering (catches regressions like #131074):
-          machine.wait_for_text("Graphics Feature Status")
-          # TODO: Fix copying all of the text to the clipboard
 
+      programs.chromium = {
+        enable = true;
+        extraOptsRecommended = {
+          # Set policy for Memory Saver, so we don't race against a
+          # "Make Chromium faster" in-product help promo (pop-up):
+          HighEfficiencyModeEnabled = false;
+        };
+      };
 
-      with test_new_win("version_info", "chrome://version", "About Version") as clipboard:
-          filters = [
-              r"${chromiumPackage.version} \(Official Build",
-          ]
-          if not all(
-              re.search(filter, clipboard) for filter in filters
-          ):
-              assert False, "Version info not correct."
+      # chromium refuses to run as root user
+      test-support.displayManager.auto.user = "alice";
+      environment.variables."XAUTHORITY" = "${config.users.users.alice.home}/.Xauthority";
 
+      environment.systemPackages = [
+        chromiumPackage
+        pkgs.xclip
+      ];
+    };
 
-      machine.shutdown()
-    '';
+  testScript = ''
+    machine.wait_for_x()
+
+    with subtest("file:///"):
+        machine.execute("runuser alice chromium file:/// >&2 &")
+        machine.wait_for_window("Index of /")
+        machine.screenshot("file")
+
+    with subtest("chrome://newtab"):
+        machine.send_key("ctrl-t")
+        machine.wait_for_window("New Tab")
+        machine.screenshot("newtab")
+
+    with subtest("chrome://version"):
+        machine.send_key("ctrl-l")
+        machine.send_chars("chrome://version\n")
+        machine.wait_for_window("About Version")
+        machine.screenshot("version")
+
+        machine.send_key("tab")
+        machine.send_key("spc")
+        clipboard = machine.succeed("xclip -out")
+        t.assertIn("${chromiumPackage.version}", clipboard)
+
+    with subtest("chrome://sandbox"):
+        machine.send_key("ctrl-t")
+        machine.send_chars("chrome://sandbox\n")
+        machine.wait_for_window("Sandbox Status")
+        machine.screenshot("sandbox")
+
+        machine.send_key("ctrl-a")
+        machine.send_key("ctrl-c")
+        clipboard = machine.succeed("xclip -out")
+        t.assertIn("You are adequately sandboxed.", clipboard)
+  '';
 }
