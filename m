From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixosTests.chromium: migrate to runTest
Date: Thu, 29 Oct 2026 18:56:46 +0000
Message-ID: <580634.patch.2adbb7b11767@nixpkgs.nixlore.dev>
In-Reply-To: <580634@nixpkgs.nixlore.dev>
References: <580634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580634/commits/2adbb7b11767382f78450d9e564a094d6476d71f
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   5 +-
 nixos/tests/chromium.nix  | 506 ++++++++++++++++++--------------------
 2 files changed, 249 insertions(+), 262 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2c604f9f3bc2..b8340502f095 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -419,7 +419,10 @@ in
   chhoto-url = runTest ./chhoto-url.nix;
   chipass = runTest ./chipass.nix;
   chromadb = runTest ./chromadb.nix;
-  chromium = (handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./chromium.nix { }).stable or { };
+  chromium = runTestOn [ "aarch64-linux" "x86_64-linux" ] {
+    imports = [ ./chromium.nix ];
+    _module.args.chromiumPackage = pkgs.chromium;
+  };
   chrony = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony.nix;
   chrony-ptp = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./chrony-ptp.nix;
   cinnamon = runTest ./cinnamon.nix;
diff --git a/nixos/tests/chromium.nix b/nixos/tests/chromium.nix
index 1efdad4e542a..051aedcce5bd 100644
--- a/nixos/tests/chromium.nix
+++ b/nixos/tests/chromium.nix
@@ -1,22 +1,10 @@
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../.. { inherit system config; },
-  channelMap ? {
-    # Maps "channels" to packages
-    stable = pkgs.chromium;
-    beta = pkgs.chromiumBeta;
-    dev = pkgs.chromiumDev;
-    ungoogled = pkgs.ungoogled-chromium;
-    chrome-stable = pkgs.google-chrome;
-    chrome-beta = pkgs.google-chrome-beta;
-    chrome-dev = pkgs.google-chrome-dev;
-  },
+  lib,
+  pkgs,
+  chromiumPackage,
+  ...
 }:
 
-with import ../lib/testing-python.nix { inherit system pkgs; };
-with pkgs.lib;
-
 let
   user = "alice";
 
@@ -39,251 +27,247 @@ let
   '';
 in
 
-mapAttrs (
-  channel: chromiumPkg:
-  makeTest {
-    name = "chromium-${channel}";
-    meta = {
-      maintainers = with maintainers; [
-        aszlig
-      ];
-    }
-    // optionalAttrs (chromiumPkg.meta ? timeout) {
-      # https://github.com/NixOS/hydra/issues/591#issuecomment-435125621
-      # Note: optionalAttrs is used since meta.timeout is not set for Google Chrome
-      inherit (chromiumPkg.meta) timeout;
-    };
+{
+  inherit (chromiumPackage) name;
 
-    enableOCR = true;
-
-    nodes.machine =
-      { ... }:
-      {
-        imports = [
-          ./common/user-account.nix
-          ./common/x11.nix
-        ];
-        virtualisation.memorySize = 2047;
-        test-support.displayManager.auto.user = user;
-        environment = {
-          systemPackages = [ chromiumPkg ];
-          variables."XAUTHORITY" = "/home/alice/.Xauthority";
-        };
+  meta = {
+    inherit (chromiumPackage.meta) maintainers;
+  }
+  // lib.optionalAttrs (chromiumPackage.meta ? timeout) {
+    # https://github.com/NixOS/hydra/issues/591#issuecomment-435125621
+    # Note: optionalAttrs is used since meta.timeout is not set for Google Chrome
+    inherit (chromiumPackage.meta) timeout;
+  };
+
+  enableOCR = true;
+
+  nodes.machine =
+    { ... }:
+    {
+      imports = [
+        ./common/user-account.nix
+        ./common/x11.nix
+      ];
+      virtualisation.memorySize = 2047;
+      test-support.displayManager.auto.user = user;
+      environment = {
+        systemPackages = [ chromiumPackage ];
+        variables."XAUTHORITY" = "/home/alice/.Xauthority";
       };
+    };
 
-    testScript =
-      let
-        xdo =
-          name: text:
-          let
-            xdoScript = pkgs.writeText "${name}.xdo" text;
-          in
-          "${pkgs.xdotool}/bin/xdotool ${xdoScript}";
-      in
-      ''
-        import shlex
-        import re
-        from contextlib import contextmanager
-
-
-        major_version = "${versions.major (getVersion chromiumPkg.name)}"
-
-
-        # Run as user alice
-        def ru(cmd):
-            return "su - ${user} -c " + shlex.quote(cmd)
-
-
-        def launch_browser():
-            """Launches the web browser with the correct options."""
-            # Determine the name of the binary:
-            pname = "${getName chromiumPkg.name}"
-            if pname.find("chromium") != -1:
-                binary = "chromium"  # Same name for all channels and ungoogled-chromium
-            elif pname == "google-chrome":
-                binary = "google-chrome-stable"
-            elif pname == "google-chrome-dev":
-                binary = "google-chrome-unstable"
-            else:  # For google-chrome-beta and as fallback:
-                binary = pname
-            # Add optional CLI options:
-            options = []
-            if major_version > "95" and not pname.startswith("google-chrome"):
-                # Workaround to avoid a GPU crash:
-                options.append("--use-gl=swiftshader")
-            # Launch the process:
-            options.append("file://${startupHTML}")
-            machine.succeed(ru(f'ulimit -c unlimited; {binary} {shlex.join(options)} >&2 & disown'))
-            if binary.startswith("google-chrome"):
-                # Need to click away the first window:
-                machine.wait_for_text("Make Google Chrome the default browser")
-                machine.screenshot("google_chrome_default_browser_prompt")
-                machine.send_key("ret")
-
-
-        def create_new_win():
-            """Creates a new Chromium window."""
-            with machine.nested("Creating a new Chromium window"):
-                machine.wait_until_succeeds(
-                    ru(
-                        "${xdo "create_new_win-select_main_window" ''
-                          search --onlyvisible --name "startup done"
-                          windowfocus --sync
-                          windowactivate --sync
-                        ''}"
-                    )
-                )
-                machine.send_key("ctrl-n")
-                # Wait until the new window appears:
-                machine.wait_until_succeeds(
-                    ru(
-                        "${xdo "create_new_win-wait_for_window" ''
-                          search --onlyvisible --name "New Tab"
-                          windowfocus --sync
-                          windowactivate --sync
-                        ''}"
-                    )
-                )
-
-
-        def close_new_tab_win():
-            """Closes the Chromium window with the title "New Tab"."""
-            machine.wait_until_succeeds(
-                ru(
-                    "${xdo "close_new_tab_win-select_main_window" ''
-                      search --onlyvisible --name "New Tab"
-                      windowfocus --sync
-                      windowactivate --sync
-                    ''}"
-                )
-            )
-            machine.send_key("ctrl-w")
-            # Wait until the closed window disappears:
-            machine.wait_until_fails(
-                ru(
-                    "${xdo "close_new_tab_win-wait_for_close" ''
-                      search --onlyvisible --name "New Tab"
-                    ''}"
-                )
-            )
-
-
-        @contextmanager
-        def test_new_win(description, url, window_name):
-            create_new_win()
-            machine.wait_for_window("New Tab")
-            machine.send_chars(f"{url}\n")
-            machine.wait_for_window(window_name)
-            machine.screenshot(description)
-            machine.succeed(
-                ru(
-                    "${xdo "copy-all" ''
-                      key --delay 1000 Ctrl+a Ctrl+c
-                    ''}"
-                )
-            )
-            clipboard = machine.succeed(
-                ru("${pkgs.xclip}/bin/xclip -o")
-            )
-            if url == "chrome://gpu":
-                clipboard = ""  # TODO: We cannot copy the text via Ctrl+a
-            print(f"{description} window content:\n{clipboard}")
-            with machine.nested(description):
-                yield clipboard
-            # Close the newly created window:
-            machine.send_key("ctrl-w")
-
-
-        machine.wait_for_x()
-
-        launch_browser()
-
-        machine.wait_for_text("startup done")
-        machine.wait_until_succeeds(
-            ru(
-                "${xdo "check-startup" ''
-                  search --sync --onlyvisible --name "startup done"
-                  # close first start help popup
-                  key -delay 1000 Escape
-                  windowfocus --sync
-                  windowactivate --sync
-                ''}"
-            )
-        )
-
-        create_new_win()
-        # Optional: Wait for the new tab page to fully load before taking the screenshot:
-        machine.wait_for_text("Web Store")
-        machine.screenshot("empty_windows")
-        close_new_tab_win()
-
-        machine.screenshot("startup_done")
-
-        with test_new_win("sandbox_info", "chrome://sandbox", "Sandbox Status") as clipboard:
-            filters = [
-                "layer 1 sandbox.*namespace",
-                "pid namespaces.*yes",
-                "network namespaces.*yes",
-                "seccomp.*sandbox.*yes",
-                "you are adequately sandboxed",
-            ]
-            if not all(
-                re.search(filter, clipboard, flags=re.DOTALL | re.IGNORECASE)
-                for filter in filters
-            ):
-                assert False, f"sandbox not working properly: {clipboard}"
-
-            machine.sleep(1)
-            machine.succeed(
-                ru(
-                    "${xdo "find-window-after-copy" ''
-                      search --onlyvisible --name "Sandbox Status"
-                    ''}"
-                )
-            )
-
-            clipboard = machine.succeed(
-                ru(
-                    "echo void | ${pkgs.xclip}/bin/xclip -i >&2"
-                )
-            )
-            machine.succeed(
-                ru(
-                    "${xdo "copy-sandbox-info" ''
-                      key --delay 1000 Ctrl+a Ctrl+c
-                    ''}"
-                )
-            )
-
-            clipboard = machine.succeed(
-                ru("${pkgs.xclip}/bin/xclip -o")
-            )
-            if not all(
-                re.search(filter, clipboard, flags=re.DOTALL | re.IGNORECASE)
-                for filter in filters
-            ):
-                assert False, f"copying twice in a row does not work properly: {clipboard}"
-
-            machine.screenshot("after_copy_from_chromium")
-
-
-        with test_new_win("gpu_info", "chrome://gpu", "GPU Internals"):
-            # To check the text rendering (catches regressions like #131074):
-            machine.wait_for_text("Graphics Feature Status")
-            # TODO: Fix copying all of the text to the clipboard
-
-
-        with test_new_win("version_info", "chrome://version", "About Version") as clipboard:
-            filters = [
-                r"${chromiumPkg.version} \(Official Build",
-            ]
-            if not all(
-                re.search(filter, clipboard) for filter in filters
-            ):
-                assert False, "Version info not correct."
-
-
-        machine.shutdown()
-      '';
-  }
-) channelMap
+  testScript =
+    let
+      xdo =
+        name: text:
+        let
+          xdoScript = pkgs.writeText "${name}.xdo" text;
+        in
+        "${pkgs.xdotool}/bin/xdotool ${xdoScript}";
+    in
+    ''
+      import shlex
+      import re
+      from contextlib import contextmanager
+
+
+      major_version = "${lib.versions.major chromiumPackage.version}"
+
+
+      # Run as user alice
+      def ru(cmd):
+          return "su - ${user} -c " + shlex.quote(cmd)
+
+
+      def launch_browser():
+          """Launches the web browser with the correct options."""
+          # Determine the name of the binary:
+          pname = "${lib.getName chromiumPackage}"
+          if pname.find("chromium") != -1:
+              binary = "chromium"  # Same name for all channels and ungoogled-chromium
+          elif pname == "google-chrome":
+              binary = "google-chrome-stable"
+          elif pname == "google-chrome-dev":
+              binary = "google-chrome-unstable"
+          else:  # For google-chrome-beta and as fallback:
+              binary = pname
+          # Add optional CLI options:
+          options = []
+          if major_version > "95" and not pname.startswith("google-chrome"):
+              # Workaround to avoid a GPU crash:
+              options.append("--use-gl=swiftshader")
+          # Launch the process:
+          options.append("file://${startupHTML}")
+          machine.succeed(ru(f'ulimit -c unlimited; {binary} {shlex.join(options)} >&2 & disown'))
+          if binary.startswith("google-chrome"):
+              # Need to click away the first window:
+              machine.wait_for_text("Make Google Chrome the default browser")
+              machine.screenshot("google_chrome_default_browser_prompt")
+              machine.send_key("ret")
+
+
+      def create_new_win():
+          """Creates a new Chromium window."""
+          with machine.nested("Creating a new Chromium window"):
+              machine.wait_until_succeeds(
+                  ru(
+                      "${xdo "create_new_win-select_main_window" ''
+                        search --onlyvisible --name "startup done"
+                        windowfocus --sync
+                        windowactivate --sync
+                      ''}"
+                  )
+              )
+              machine.send_key("ctrl-n")
+              # Wait until the new window appears:
+              machine.wait_until_succeeds(
+                  ru(
+                      "${xdo "create_new_win-wait_for_window" ''
+                        search --onlyvisible --name "New Tab"
+                        windowfocus --sync
+                        windowactivate --sync
+                      ''}"
+                  )
+              )
+
+
+      def close_new_tab_win():
+          """Closes the Chromium window with the title "New Tab"."""
+          machine.wait_until_succeeds(
+              ru(
+                  "${xdo "close_new_tab_win-select_main_window" ''
+                    search --onlyvisible --name "New Tab"
+                    windowfocus --sync
+                    windowactivate --sync
+                  ''}"
+              )
+          )
+          machine.send_key("ctrl-w")
+          # Wait until the closed window disappears:
+          machine.wait_until_fails(
+              ru(
+                  "${xdo "close_new_tab_win-wait_for_close" ''
+                    search --onlyvisible --name "New Tab"
+                  ''}"
+              )
+          )
+
+
+      @contextmanager
+      def test_new_win(description, url, window_name):
+          create_new_win()
+          machine.wait_for_window("New Tab")
+          machine.send_chars(f"{url}\n")
+          machine.wait_for_window(window_name)
+          machine.screenshot(description)
+          machine.succeed(
+              ru(
+                  "${xdo "copy-all" ''
+                    key --delay 1000 Ctrl+a Ctrl+c
+                  ''}"
+              )
+          )
+          clipboard = machine.succeed(
+              ru("${pkgs.xclip}/bin/xclip -o")
+          )
+          if url == "chrome://gpu":
+              clipboard = ""  # TODO: We cannot copy the text via Ctrl+a
+          print(f"{description} window content:\n{clipboard}")
+          with machine.nested(description):
+              yield clipboard
+          # Close the newly created window:
+          machine.send_key("ctrl-w")
+
+
+      machine.wait_for_x()
+
+      launch_browser()
+
+      machine.wait_for_text("startup done")
+      machine.wait_until_succeeds(
+          ru(
+              "${xdo "check-startup" ''
+                search --sync --onlyvisible --name "startup done"
+                # close first start help popup
+                key -delay 1000 Escape
+                windowfocus --sync
+                windowactivate --sync
+              ''}"
+          )
+      )
+
+      create_new_win()
+      # Optional: Wait for the new tab page to fully load before taking the screenshot:
+      machine.wait_for_text("Web Store")
+      machine.screenshot("empty_windows")
+      close_new_tab_win()
+
+      machine.screenshot("startup_done")
+
+      with test_new_win("sandbox_info", "chrome://sandbox", "Sandbox Status") as clipboard:
+          filters = [
+              "layer 1 sandbox.*namespace",
+              "pid namespaces.*yes",
+              "network namespaces.*yes",
+              "seccomp.*sandbox.*yes",
+              "you are adequately sandboxed",
+          ]
+          if not all(
+              re.search(filter, clipboard, flags=re.DOTALL | re.IGNORECASE)
+              for filter in filters
+          ):
+              assert False, f"sandbox not working properly: {clipboard}"
+
+          machine.sleep(1)
+          machine.succeed(
+              ru(
+                  "${xdo "find-window-after-copy" ''
+                    search --onlyvisible --name "Sandbox Status"
+                  ''}"
+              )
+          )
+
+          clipboard = machine.succeed(
+              ru(
+                  "echo void | ${pkgs.xclip}/bin/xclip -i >&2"
+              )
+          )
+          machine.succeed(
+              ru(
+                  "${xdo "copy-sandbox-info" ''
+                    key --delay 1000 Ctrl+a Ctrl+c
+                  ''}"
+              )
+          )
+
+          clipboard = machine.succeed(
+              ru("${pkgs.xclip}/bin/xclip -o")
+          )
+          if not all(
+              re.search(filter, clipboard, flags=re.DOTALL | re.IGNORECASE)
+              for filter in filters
+          ):
+              assert False, f"copying twice in a row does not work properly: {clipboard}"
+
+          machine.screenshot("after_copy_from_chromium")
+
+
+      with test_new_win("gpu_info", "chrome://gpu", "GPU Internals"):
+          # To check the text rendering (catches regressions like #131074):
+          machine.wait_for_text("Graphics Feature Status")
+          # TODO: Fix copying all of the text to the clipboard
+
+
+      with test_new_win("version_info", "chrome://version", "About Version") as clipboard:
+          filters = [
+              r"${chromiumPackage.version} \(Official Build",
+          ]
+          if not all(
+              re.search(filter, clipboard) for filter in filters
+          ):
+              assert False, "Version info not correct."
+
+
+      machine.shutdown()
+    '';
+}
