From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/collabora-online: nixos test for nextcloud integration
Date: Fri, 24 Apr 2026 08:43:47 +0000
Message-ID: <513025.patch.2052446364ec@nixpkgs.nixlore.dev>
In-Reply-To: <513025@nixpkgs.nixlore.dev>
References: <513025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513025/commits/2052446364ecf6d41b8b0e26a5c69ac570ca37df
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 nixos/tests/all-tests.nix                     |   4 +
 .../collabora/basic_interaction_test.py       | 103 +++++++++++
 nixos/tests/web-apps/collabora/default.nix    |   4 +
 .../web-apps/collabora/nextcloud-online.nix   | 167 ++++++++++++++++++
 pkgs/by-name/co/collabora-online/package.nix  |  36 ++--
 5 files changed, 301 insertions(+), 13 deletions(-)
 create mode 100644 nixos/tests/web-apps/collabora/basic_interaction_test.py
 create mode 100644 nixos/tests/web-apps/collabora/default.nix
 create mode 100644 nixos/tests/web-apps/collabora/nextcloud-online.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f6093eb7e14a..5a5e90b085e3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -373,6 +373,10 @@ in
   cocoon = runTest ./cocoon.nix;
   code-server = runTest ./code-server.nix;
   coder = runTest ./coder.nix;
+  collabora = import ./web-apps/collabora {
+    inherit (pkgs) lib;
+    inherit runTest;
+  };
   collectd = runTest ./collectd.nix;
   commafeed = runTest ./commafeed.nix;
   connman = runTest ./connman.nix;
diff --git a/nixos/tests/web-apps/collabora/basic_interaction_test.py b/nixos/tests/web-apps/collabora/basic_interaction_test.py
new file mode 100644
index 000000000000..a4bc3fa3db67
--- /dev/null
+++ b/nixos/tests/web-apps/collabora/basic_interaction_test.py
@@ -0,0 +1,103 @@
+import os
+import sys
+import tempfile
+import time
+from playwright.sync_api import sync_playwright
+import openpyxl
+
+TEST_CONTENT = "Welcome to Nixos"
+
+
+def run_test():
+    is_headful = os.getenv("HEADFUL") == "1"
+
+    with sync_playwright() as p:
+        browser = p.chromium.launch(headless=not is_headful)
+
+        context = browser.new_context(
+            accept_downloads=True, record_video_dir="/tmp/videos/"
+        )
+        page = context.new_page()
+
+        print("Log in")
+        page.goto("http://localhost:8180/")
+        page.locator("#user").fill("root")
+        page.locator("#password").fill("a")
+        page.locator("button[type='submit']").click()
+
+        print("Create spreadsheet")
+        page.goto("http://localhost:8180/apps/files/files")
+
+        page.locator(".modal-container").get_by_role("button", name="Close").click(
+            timeout=60 * 1000
+        )
+        page.get_by_role("button", name="New").click()
+        page.get_by_role("menuitem", name="New spreadsheet").click()
+        page.get_by_role("button", name="Create").click()
+
+        iframe = page.locator("iframe").content_frame
+
+        print("waiting for UI to load")
+        iframe.locator("#toolbar-up").wait_for(state="visible", timeout=60 * 1000)
+        time.sleep(5)
+
+        text_layer = iframe.locator(".ui-custom-textarea-text-layer")
+        text_layer.click()
+
+        page.keyboard.type(TEST_CONTENT, delay=100)
+        page.keyboard.press("Enter")
+        time.sleep(5)
+
+        iframe.get_by_role("button", name="Save").click()
+        time.sleep(5)
+
+        iframe.get_by_role("button", name="Close document").click(force=True)
+        time.sleep(5)
+
+        def verify_remote_file() -> str:
+            response = context.request.get(
+                "http://localhost:8180/remote.php/webdav/New%20spreadsheet.xlsx"
+            )
+            if not response.ok:
+                return "File locked or unavailable"
+
+            with tempfile.NamedTemporaryFile(delete=False, suffix=".xlsx") as tmp:
+                tmp.write(response.body())
+                download_path = tmp.name
+
+            try:
+                wb = openpyxl.load_workbook(download_path)
+                return str(wb.active["A1"].value)
+            except Exception:
+                return "File corrupt or mid-write"
+            finally:
+                if os.path.exists(download_path):
+                    os.remove(download_path)
+
+        timeout_seconds = 30
+        start_time = time.time()
+        is_successful = False
+        last_value = None
+
+        while time.time() - start_time < timeout_seconds:
+            last_value = verify_remote_file()
+
+            if last_value == TEST_CONTENT:
+                print("Content verified successfully")
+                is_successful = True
+                break
+
+            time.sleep(1)
+
+        if not is_successful:
+            print(
+                f"Error: Backend failed to sync within {timeout_seconds} seconds. Last seen value: '{last_value}'"
+            )
+            sys.exit(1)
+
+        context.close()
+        browser.close()
+
+
+if __name__ == "__main__":
+    run_test()
diff --git a/nixos/tests/web-apps/collabora/default.nix b/nixos/tests/web-apps/collabora/default.nix
new file mode 100644
index 000000000000..9b010297f1ce
--- /dev/null
+++ b/nixos/tests/web-apps/collabora/default.nix
@@ -0,0 +1,4 @@
+{ lib, runTest }:
+lib.recurseIntoAttrs {
+  nextcloud = runTest ./nextcloud-online.nix;
+}
diff --git a/nixos/tests/web-apps/collabora/nextcloud-online.nix b/nixos/tests/web-apps/collabora/nextcloud-online.nix
new file mode 100644
index 000000000000..0b334632738c
--- /dev/null
+++ b/nixos/tests/web-apps/collabora/nextcloud-online.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+let
+  hostname = "localhost";
+  nextcloudPort = 8180;
+  collaboraPort = 9980;
+
+  python = pkgs.python3.withPackages (
+    p: with p; [
+      playwright
+      openpyxl
+    ]
+  );
+
+  run-collabora-test = pkgs.writeShellScriptBin "run-collabora-test" ''
+    set -euo pipefail
+
+    export PLAYWRIGHT_BROWSERS_PATH=${pkgs.playwright-driver.browsers}
+    export PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1
+
+    # check if attached to a terminal
+    if [ -t 1 ]; then
+      # interactive testing
+      export HEADFUL=''${HEADFUL:-1}
+      export PWDEBUG=''${PWDEBUG:-0}
+
+      if [ "$(id -u)" = "0" ] && [ -d "/home/alice" ]; then
+        exec su alice -c "env DISPLAY=:0 \
+          HEADFUL=$HEADFUL \
+          PWDEBUG=$PWDEBUG \
+          PLAYWRIGHT_BROWSERS_PATH=$PLAYWRIGHT_BROWSERS_PATH \
+          PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD=1 \
+          ${lib.getExe python} ${./basic_interaction_test.py}"
+      else
+        exec ${lib.getExe python} ${./basic_interaction_test.py}
+      fi
+    else
+      # non-interactive nixos test
+
+      # Print instructions to the nix logs
+      cat <<'EOF' | tee >(systemd-cat -t collabora-e2e-test)
+    ================================================================================
+    NOTE: The collabora e2e test can be run either inside the vm or on the host
+      - First, run `nix run .#nixosTests.collabora.driverInteractive -L` and `start_all()` inside the repl
+      - Then `nix run .#nixosTests.collabora.interactive-script` to run the full test interactively
+      - Or `env PWDEBUG=1 nix run .#nixosTests.collabora.interactive-script` to show the playwright inspector to debug
+    ================================================================================
+    EOF
+
+      echo "Starting e2e test..." | systemd-cat -t collabora-e2e-test
+      ${lib.getExe python} ${./basic_interaction_test.py} 2>&1 | tee >(systemd-cat -t collabora-e2e)
+    fi
+  '';
+
+in
+{
+  name = "Collabora online nextcloud integration test";
+
+  nodes.machine =
+    { config, pkgs, ... }:
+    {
+      services.nextcloud = {
+        enable = true;
+        hostName = hostname;
+        config.adminpassFile = "/etc/nextcloud-admin-pass";
+        config.dbtype = "sqlite";
+        extraApps = {
+          inherit (config.services.nextcloud.package.packages.apps) richdocuments;
+        };
+      };
+      services.nginx.defaultHTTPListenPort = nextcloudPort;
+      # WARNING: use proper secret management scheme in a production configuration
+      # See https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes
+      environment.etc."nextcloud-admin-pass".text = "a";
+
+      services.collabora-online = {
+        enable = true;
+        port = collaboraPort;
+        settings = {
+          ssl.enable = false;
+          ssl.termination = false;
+          logging.level = "trace";
+        };
+        aliasGroups = [ { host = "http://${hostname}:${toString nextcloudPort}"; } ];
+      };
+
+      systemd.services.nextcloud-setup-collabora = {
+        after = [ "nextcloud-setup.service" ];
+        wantedBy = [ "multi-user.target" ];
+        path = [ config.services.nextcloud.occ ];
+        serviceConfig = {
+          Type = "oneshot";
+          User = "nextcloud";
+        };
+        script = ''
+          nextcloud-occ config:app:set richdocuments disable_certificate_verification --value yes
+          nextcloud-occ richdocuments:setup --wopi-url=http://${hostname}:${toString collaboraPort}
+        '';
+      };
+
+      networking.firewall.enable = false;
+      environment.systemPackages = [
+        python
+        run-collabora-test
+      ];
+
+      # more cores and memory to improve collabora-online performance
+      virtualisation.memorySize = lib.mkForce 8192;
+      virtualisation.cores = 4;
+      fileSystems."/var/lib/nextcloud" = {
+        device = "tmpfs";
+        fsType = "tmpfs";
+        options = [ "size=512M" "mode=0750" "uid=nextcloud" "gid=nextcloud" ];
+      };
+    };
+
+  testScript = /* py */ ''
+    import os
+    start_all()
+    machine.wait_for_open_port(8180)
+    machine.wait_for_open_port(9980)
+    machine.wait_for_unit("multi-user.target")
+
+    machine.wait_for_console_text("fpm is running")
+
+    print(machine.succeed("run-collabora-test"))
+    out_dir = os.environ.get("out", os.getcwd())
+    machine.copy_from_vm("/tmp/videos", out_dir)
+  '';
+
+  passthru.interactive-script = run-collabora-test;
+
+  # Debug interactively with:
+  # - nix run .#nixosTests.collabora.driverInteractive -L
+  # - run_tests()
+  # ssh -o User=root vsock%3 (can also do vsock/3, but % works with scp etc.)
+  interactive.sshBackdoor.enable = true;
+
+  interactive.nodes.machine =
+    { lib, ... }:
+    {
+      imports = [
+        ../../common/x11.nix
+        ../../common/user-account.nix
+      ];
+      services.xserver.enable = true;
+      test-support.displayManager.auto.user = "alice";
+
+      virtualisation.forwardPorts = [
+        {
+          from = "host";
+          guest.port = nextcloudPort;
+          host.port = nextcloudPort;
+        }
+        {
+          from = "host";
+          guest.port = collaboraPort;
+          host.port = collaboraPort;
+        }
+      ];
+    };
+
+  meta.maintainers = with lib.maintainers; [ xzfc ] ++ lib.teams.ngi.members;
+}
diff --git a/pkgs/by-name/co/collabora-online/package.nix b/pkgs/by-name/co/collabora-online/package.nix
index 2a68b03e0e71..7062cc351e2d 100644
--- a/pkgs/by-name/co/collabora-online/package.nix
+++ b/pkgs/by-name/co/collabora-online/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchpatch,
   fetchNpmDeps,
+  fontconfig,
   lib,
   libcap,
   libpng,
@@ -20,12 +21,16 @@
   rsync,
   stdenv,
   zstd,
+  nixosTests,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "collabora-online";
   version = "25.04.9-4";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "CollaboraOnline";
     repo = "online";
@@ -35,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
+    fontconfig
     nodejs
     npmHooks.npmConfigHook
     pkg-config
@@ -62,8 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--disable-setcap"
     "--disable-werror"
     "--enable-silent-rules"
-    "--with-lo-path=${libreoffice-collabora}/lib/collaboraoffice"
-    "--with-lokit-path=${libreoffice-collabora.src}/include"
+    "--with-lo-path=${finalAttrs.passthru.libreoffice}/lib/collaboraoffice"
+    "--with-lokit-path=${finalAttrs.passthru.libreoffice.src}/include"
   ];
 
   patches = [
@@ -71,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    cp ${./package-lock.json} ${finalAttrs.npmRoot}/package-lock.json
+    cp ${./package-lock.json} ${finalAttrs.env.npmRoot}/package-lock.json
 
     patchShebangs browser/util/*.py coolwsd-systemplate-setup scripts/*
     substituteInPlace configure.ac --replace-fail '/usr/bin/env python3' python3
@@ -82,20 +88,24 @@ stdenv.mkDerivation (finalAttrs: {
     cp etc/ca-chain.cert.pem etc/cert.pem etc/key.pem $out/etc/coolwsd
   '';
 
-  npmDeps = fetchNpmDeps {
-    unpackPhase = "true";
-    # TODO: Use upstream `npm-shrinkwrap.json` once it's fixed
-    # https://github.com/CollaboraOnline/online/issues/9644
-    postPatch = ''
-      cp ${./package-lock.json} package-lock.json
-    '';
-    hash = "sha256-c78C5yt/RH4jmjZpaBskV+1u4wTTVJoWjFqq6eNUVOA=";
-  };
+  env = {
+    npmDeps = fetchNpmDeps {
+      unpackPhase = "true";
+      # TODO: Use upstream `npm-shrinkwrap.json` once it's fixed
+      # https://github.com/CollaboraOnline/online/issues/9644
+      postPatch = ''
+        cp ${./package-lock.json} package-lock.json
+      '';
+      hash = "sha256-c78C5yt/RH4jmjZpaBskV+1u4wTTVJoWjFqq6eNUVOA=";
+    };
 
-  npmRoot = "browser";
+    npmRoot = "browser";
+  };
 
   passthru = {
     libreoffice = libreoffice-collabora; # Used by NixOS module.
+    updateScript = ./update.sh;
+    tests = nixosTests.collabora;
   };
 
   meta = {
