From: "Yernar Tursynali" <dev@zxc.sx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/tests/xray: init
Date: Tue, 10 Nov 2026 16:39:11 +0000
Message-ID: <586236.patch.0ba65494106d@nixpkgs.nixlore.dev>
In-Reply-To: <586236@nixpkgs.nixlore.dev>
References: <586236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586236/commits/0ba65494106d1cc5e624def767e0d493e28b42b7
X-GitHub-Login: yet-another-merura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   1 +
 nixos/tests/xray.nix      | 115 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 116 insertions(+)
 create mode 100644 nixos/tests/xray.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3fc63c743d63..2061514e3be3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2048,6 +2048,7 @@ in
   xmonad = runTest ./xmonad.nix;
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
   xpadneo = runTest ./xpadneo.nix;
+  xray = import ./xray.nix { inherit runTest; };
   xrdp = runTest ./xrdp.nix;
   xrdp-with-audio-pulseaudio = runTest ./xrdp-with-audio-pulseaudio.nix;
   xscreensaver = runTest ./xscreensaver.nix;
diff --git a/nixos/tests/xray.nix b/nixos/tests/xray.nix
new file mode 100644
index 000000000000..bc2652690780
--- /dev/null
+++ b/nixos/tests/xray.nix
@@ -0,0 +1,115 @@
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
+        # Traffic from vless_in may not reach loopback addresses by default.
+        settings.finalRules = [
+          {
+            action = "allow";
+            ip = [
+              "127.0.0.0/8"
+              "::1/128"
+            ];
+          }
+        ];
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
+    name: xrayConfig:
+    runTest {
+      name = "xray-${name}";
+
+      nodes.machine =
+        { pkgs, ... }:
+        {
+          environment.systemPackages = [ pkgs.curl ];
+          services.xray = {
+            enable = true;
+          }
+          // xrayConfig pkgs;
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
+  settings = makeTest "settings" (_: {
+    settings = xraySettings;
+  });
+  yaml = makeTest "yaml" (pkgs: {
+    settingsFile = (pkgs.formats.yaml { }).generate "xray.yaml" xraySettings;
+  });
+  toml = makeTest "toml" (pkgs: {
+    settingsFile = (pkgs.formats.toml { }).generate "xray.toml" xraySettings;
+  });
+}
