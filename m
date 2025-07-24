From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] nixosTests.omnom: split config
Date: Thu, 24 Jul 2025 02:08:39 +0000
Message-ID: <427942.patch.551b9d240740@nixpkgs.nixlore.dev>
In-Reply-To: <427942@nixpkgs.nixlore.dev>
References: <427942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427942/commits/551b9d240740fcc6e0946c741f430fb76bf30898
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix     |   2 +-
 nixos/tests/omnom.nix         | 138 ----------------------------------
 nixos/tests/omnom/config.nix  |  36 +++++++++
 nixos/tests/omnom/default.nix | 105 ++++++++++++++++++++++++++
 4 files changed, 142 insertions(+), 139 deletions(-)
 delete mode 100644 nixos/tests/omnom.nix
 create mode 100644 nixos/tests/omnom/config.nix
 create mode 100644 nixos/tests/omnom/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7aa2dbdbdaf5..4d7a5defc0fb 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1052,7 +1052,7 @@ in
   ollama-cuda = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-cuda.nix;
   ollama-rocm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ollama-rocm.nix;
   ombi = runTest ./ombi.nix;
-  omnom = runTest ./omnom.nix;
+  omnom = runTest ./omnom;
   openarena = runTest ./openarena.nix;
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
diff --git a/nixos/tests/omnom.nix b/nixos/tests/omnom.nix
deleted file mode 100644
index e21432980df1..000000000000
--- a/nixos/tests/omnom.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{ lib, ... }:
-let
-  servicePort = 9090;
-in
-{
-  name = "Basic Omnom Test";
-  meta = {
-    maintainers = lib.teams.ngi.members;
-  };
-
-  nodes = {
-    server =
-      { pkgs, ... }:
-      {
-        imports = [
-          ./common/x11.nix
-        ];
-
-        services.omnom = {
-          enable = true;
-          openFirewall = true;
-
-          port = servicePort;
-
-          settings = {
-            app = {
-              disable_signup = false; # restrict CLI user-creation
-              results_per_page = 50;
-            };
-            server.address = "0.0.0.0:${toString servicePort}";
-          };
-        };
-
-        programs.firefox = {
-          enable = true;
-          # librewolf allows installations of unsigned extensions
-          package = pkgs.wrapFirefox pkgs.librewolf-unwrapped {
-            nixExtensions = [
-              (
-                let
-                  # specified in manifest.json of the addon
-                  extid = "{f0bca7ce-0cda-41dc-9ea8-126a50fed280}";
-                in
-                pkgs.runCommand "omnom" { passthru = { inherit extid; }; } ''
-                  mkdir -p $out
-                  cp ${pkgs.omnom}/share/addons/omnom_ext_firefox.zip $out/${extid}.xpi
-                ''
-              )
-            ];
-          };
-        };
-
-        environment.systemPackages = [ pkgs.xdotool ];
-      };
-  };
-
-  testScript =
-    # python
-    ''
-      import re
-
-      def open_omnom():
-        # Add-ons Manager
-        server.succeed("xdotool mousemove --sync 960 90 click 1")
-        server.sleep(10)
-        # omnom
-        server.succeed("xdotool mousemove --sync 700 190 click 1")
-        server.sleep(10)
-
-
-      service_url = "http://127.0.0.1:${toString servicePort}"
-
-      server.start()
-      server.wait_for_unit("omnom.service")
-      server.wait_for_open_port(${toString servicePort})
-      server.succeed(f"curl -sf '{service_url}'")
-
-      output = server.succeed("omnom create-user user user@example.com")
-      match = re.search(r"Visit (.+?) to sign in", output)
-      assert match is not None, "Login URL not found"
-      login_url = match[1].replace("0.0.0.0", "127.0.0.1")
-
-      output = server.succeed("omnom create-token user addon")
-      match = re.search(r"Token (.+?) created", output)
-      assert match is not None, "Addon token not found"
-      token = match[1]
-
-      server.wait_for_x()
-      server.succeed(f"librewolf --new-window '{login_url}' >&2 &")
-      server.wait_for_window("Omnom")
-
-      open_omnom()
-
-      # token
-      server.succeed("xdotool mousemove --sync 700 350 click 1")
-      server.succeed(f"xdotool type {token}")
-      server.sleep(10)
-
-      # url
-      server.succeed("xdotool mousemove --sync 700 470 click 1")
-      server.succeed(f"xdotool type '{service_url}'")
-      server.sleep(10)
-
-      # submit
-      server.succeed("xdotool mousemove --sync 900 520 click 1")
-      server.sleep(10)
-
-      open_omnom()
-
-      # save
-      server.succeed("xdotool mousemove --sync 900 520 click 1")
-      server.sleep(10)
-
-      # refresh
-      server.succeed("xdotool mousemove --sync 100 80 click 1")
-      server.sleep(10)
-
-      server.screenshot("home.png")
-
-      # view bookmarks
-      server.succeed("xdotool mousemove --sync 300 130 click 1")
-      server.sleep(10)
-
-      # view snapshot
-      server.succeed("xdotool mousemove --sync 970 230 click 1")
-      server.sleep(10)
-      server.succeed("xdotool mousemove --sync 160 340 click 1")
-      server.sleep(10)
-
-      server.screenshot("screenshot.png")
-
-      # view details
-      server.succeed("xdotool mousemove --sync 290 200 click 1")
-      server.sleep(10)
-
-      server.screenshot("snapshot_details.png")
-    '';
-}
diff --git a/nixos/tests/omnom/config.nix b/nixos/tests/omnom/config.nix
new file mode 100644
index 000000000000..55c2cca56f2e
--- /dev/null
+++ b/nixos/tests/omnom/config.nix
@@ -0,0 +1,36 @@
+{ config, pkgs, ... }:
+{
+  services.omnom = {
+    enable = true;
+    openFirewall = true;
+
+    port = 9090;
+
+    settings = {
+      app = {
+        disable_signup = false; # restrict CLI user-creation
+        results_per_page = 50;
+      };
+      server.address = "0.0.0.0:${toString config.services.omnom.port}";
+    };
+  };
+
+  programs.firefox = {
+    enable = true;
+    # librewolf allows installations of unsigned extensions
+    package = pkgs.wrapFirefox pkgs.librewolf-unwrapped {
+      nixExtensions = [
+        (
+          let
+            # specified in manifest.json of the addon
+            extid = "{f0bca7ce-0cda-41dc-9ea8-126a50fed280}";
+          in
+          pkgs.runCommand "omnom" { passthru = { inherit extid; }; } ''
+            mkdir -p $out
+            cp ${pkgs.omnom}/share/addons/omnom_ext_firefox.zip $out/${extid}.xpi
+          ''
+        )
+      ];
+    };
+  };
+}
diff --git a/nixos/tests/omnom/default.nix b/nixos/tests/omnom/default.nix
new file mode 100644
index 000000000000..95699f3a73a8
--- /dev/null
+++ b/nixos/tests/omnom/default.nix
@@ -0,0 +1,105 @@
+{ config, lib, ... }:
+{
+  name = "Basic Omnom Test";
+  meta = {
+    maintainers = lib.teams.ngi.members;
+  };
+
+  nodes = {
+    server =
+      { pkgs, ... }:
+      {
+        imports = [
+          ../common/x11.nix
+          ./config.nix
+        ];
+
+        environment.systemPackages = [ pkgs.xdotool ];
+      };
+  };
+
+  testScript =
+    let
+      port = toString config.nodes.server.services.omnom.port;
+    in
+    # python
+    ''
+      import re
+
+      def open_omnom():
+        # Add-ons Manager
+        server.succeed("xdotool mousemove --sync 960 90 click 1")
+        server.sleep(10)
+        # omnom
+        server.succeed("xdotool mousemove --sync 700 190 click 1")
+        server.sleep(10)
+
+
+      service_url = "http://127.0.0.1:${toString port}"
+
+      server.start()
+      server.wait_for_unit("omnom.service")
+      server.wait_for_open_port(${toString port})
+      server.succeed(f"curl -sf '{service_url}'")
+
+      output = server.succeed("omnom create-user user user@example.com")
+      match = re.search(r"Visit (.+?) to sign in", output)
+      assert match is not None, "Login URL not found"
+      login_url = match[1].replace("0.0.0.0", "127.0.0.1")
+
+      output = server.succeed("omnom create-token user addon")
+      match = re.search(r"Token (.+?) created", output)
+      assert match is not None, "Addon token not found"
+      token = match[1]
+
+      server.wait_for_x()
+      server.succeed(f"librewolf --new-window '{login_url}' >&2 &")
+      server.wait_for_window("Omnom")
+
+      open_omnom()
+
+      # token
+      server.succeed("xdotool mousemove --sync 700 350 click 1")
+      server.succeed(f"xdotool type {token}")
+      server.sleep(10)
+
+      # url
+      server.succeed("xdotool mousemove --sync 700 470 click 1")
+      server.succeed(f"xdotool type '{service_url}'")
+      server.sleep(10)
+
+      # submit
+      server.succeed("xdotool mousemove --sync 900 520 click 1")
+      server.sleep(10)
+
+      open_omnom()
+
+      # save
+      server.succeed("xdotool mousemove --sync 900 520 click 1")
+      server.sleep(10)
+
+      # refresh
+      server.succeed("xdotool mousemove --sync 100 80 click 1")
+      server.sleep(10)
+
+      server.screenshot("home.png")
+
+      # view bookmarks
+      server.succeed("xdotool mousemove --sync 300 130 click 1")
+      server.sleep(10)
+
+      # view snapshot
+      server.succeed("xdotool mousemove --sync 970 230 click 1")
+      server.sleep(10)
+      server.succeed("xdotool mousemove --sync 160 340 click 1")
+      server.sleep(10)
+
+      server.screenshot("screenshot.png")
+
+      # view details
+      server.succeed("xdotool mousemove --sync 290 200 click 1")
+      server.sleep(10)
+
+      server.screenshot("snapshot_details.png")
+    '';
+}
