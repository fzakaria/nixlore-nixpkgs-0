From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/xray: init
Date: Tue, 07 Oct 2025 16:30:21 +0000
Message-ID: <449561.patch.c9e16886fbc0@nixpkgs.nixlore.dev>
In-Reply-To: <449561@nixpkgs.nixlore.dev>
References: <449561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449561/commits/c9e16886fbc03672fe1c90ff487d49079053e520
X-GitHub-Login: merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   1 +
 nixos/tests/xray.nix      | 100 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 nixos/tests/xray.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e7276e362108..15a8ac8c1e07 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2038,6 +2038,7 @@ in
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
   xpadneo = runTest ./xpadneo.nix;
+  xray = import ./xray.nix { inherit runTest; };
   xrdp = runTest ./xrdp.nix;
   xrdp-with-audio-pulseaudio = runTest ./xrdp-with-audio-pulseaudio.nix;
   xscreensaver = runTest ./xscreensaver.nix;
diff --git a/nixos/tests/xray.nix b/nixos/tests/xray.nix
new file mode 100644
index 000000000000..fe7fff8b6eaa
--- /dev/null
+++ b/nixos/tests/xray.nix
@@ -0,0 +1,100 @@
+{ runTest }:
+let
+  xrayUser.id = "a6a46834-2150-45f8-8364-0f6f6ab32384";
+
+  # 1080 [http proxy] -> 1081 [vless] -> direct
+  xraySettings = {
+    inbounds = [
+      {
+        tag = "http_in";
+        port = 1080;
+        listen = "127.0.0.1";
+        protocol = "http";
+      }
+      {
+        tag = "vless_in";
+        port = 1081;
+        listen = "127.0.0.1";
+        protocol = "vless";
+        settings.decryption = "none";
+        settings.clients = [ xrayUser ];
+      }
+    ];
+    outbounds = [
+      {
+        tag = "vless_out";
+        protocol = "vless";
+        settings.decryption = "none";
+        settings.vnext = [
+          {
+            address = "127.0.0.1";
+            port = 1081;
+            users = [ (xrayUser // { encryption = "none"; }) ];
+          }
+        ];
+      }
+      {
+        tag = "direct";
+        protocol = "freedom";
+      }
+    ];
+    routing.rules = [
+      {
+        type = "field";
+        inboundTag = "http_in";
+        outboundTag = "vless_out";
+      }
+      {
+        type = "field";
+        inboundTag = "vless_in";
+        outboundTag = "direct";
+      }
+
+      # Assert assets "geoip" and "geosite" are accessible.
+      {
+        type = "field";
+        ip = [ "geoip:private" ];
+        domain = [ "geosite:category-ads" ];
+        outboundTag = "direct";
+      }
+    ];
+  };
+
+  makeTest =
+    settingsExtension:
+    runTest {
+      name = "xray-${settingsExtension}";
+
+      nodes.machine =
+        { pkgs, ... }:
+        {
+          environment.systemPackages = [ pkgs.curl ];
+          services.xray = {
+            enable = true;
+            inherit settingsExtension;
+            settings = xraySettings;
+          };
+          services.httpd = {
+            enable = true;
+            adminAddr = "foo@example.org";
+          };
+        };
+
+      testScript = ''
+        start_all()
+
+        machine.wait_for_unit("httpd.service")
+        machine.wait_for_unit("xray.service")
+        machine.wait_for_open_port(80)
+        machine.wait_for_open_port(1080)
+        machine.succeed(
+            "curl --fail --max-time 10 --proxy http://localhost:1080 http://localhost"
+        )
+      '';
+    };
+in
+{
+  json = makeTest "json";
+  yaml = makeTest "yaml";
+  toml = makeTest "toml";
+}
