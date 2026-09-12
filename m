From: "Nite" <n1t3@n1t3.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xray: add multiple config files test
Date: Sat, 12 Sep 2026 13:51:30 +0000
Message-ID: <562600.patch.19d31333293a@nixpkgs.nixlore.dev>
In-Reply-To: <562600@nixpkgs.nixlore.dev>
References: <562600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562600/commits/19d31333293afdb8035e723bffd0a9489dd56d33
X-GitHub-Login: n1t3y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |   2 +-
 nixos/tests/xray.nix                 | 115 ------------------
 nixos/tests/xray/default.nix         | 172 +++++++++++++++++++++++++++
 nixos/tests/xray/files/01.json       |  19 +++
 nixos/tests/xray/files/02.json       |  19 +++
 nixos/tests/xray/files/03_tail.json  |   8 ++
 nixos/tests/xray/files/expected.json |  27 +++++
 7 files changed, 246 insertions(+), 116 deletions(-)
 delete mode 100644 nixos/tests/xray.nix
 create mode 100644 nixos/tests/xray/default.nix
 create mode 100644 nixos/tests/xray/files/01.json
 create mode 100644 nixos/tests/xray/files/02.json
 create mode 100644 nixos/tests/xray/files/03_tail.json
 create mode 100644 nixos/tests/xray/files/expected.json

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..995e3798928c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2082,7 +2082,7 @@ in
   xmonad-xdg-autostart = runTest ./xmonad-xdg-autostart.nix;
   xpadneo = runTest ./xpadneo.nix;
   xpra = runTest ./xpra.nix;
-  xray = import ./xray.nix { inherit runTest; };
+  xray = import ./xray { inherit runTest; };
   xrdp = runTest ./xrdp.nix;
   xrdp-with-audio-pulseaudio = runTest ./xrdp-with-audio-pulseaudio.nix;
   xscreensaver = runTest ./xscreensaver.nix;
diff --git a/nixos/tests/xray.nix b/nixos/tests/xray.nix
deleted file mode 100644
index bc2652690780..000000000000
--- a/nixos/tests/xray.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{ runTest }:
-let
-  xrayUser.id = "a6a46834-2150-45f8-8364-0f6f6ab32384";
-
-  # 1080 [http proxy] -> 1081 [vless] -> direct
-  xraySettings = {
-    inbounds = [
-      {
-        tag = "http_in";
-        port = 1080;
-        listen = "127.0.0.1";
-        protocol = "http";
-      }
-      {
-        tag = "vless_in";
-        port = 1081;
-        listen = "127.0.0.1";
-        protocol = "vless";
-        settings.decryption = "none";
-        settings.clients = [ xrayUser ];
-      }
-    ];
-    outbounds = [
-      {
-        tag = "vless_out";
-        protocol = "vless";
-        settings.decryption = "none";
-        settings.vnext = [
-          {
-            address = "127.0.0.1";
-            port = 1081;
-            users = [ (xrayUser // { encryption = "none"; }) ];
-          }
-        ];
-      }
-      {
-        tag = "direct";
-        protocol = "freedom";
-        # Traffic from vless_in may not reach loopback addresses by default.
-        settings.finalRules = [
-          {
-            action = "allow";
-            ip = [
-              "127.0.0.0/8"
-              "::1/128"
-            ];
-          }
-        ];
-      }
-    ];
-    routing.rules = [
-      {
-        type = "field";
-        inboundTag = "http_in";
-        outboundTag = "vless_out";
-      }
-      {
-        type = "field";
-        inboundTag = "vless_in";
-        outboundTag = "direct";
-      }
-
-      # Assert assets "geoip" and "geosite" are accessible.
-      {
-        type = "field";
-        ip = [ "geoip:private" ];
-        domain = [ "geosite:category-ads" ];
-        outboundTag = "direct";
-      }
-    ];
-  };
-
-  makeTest =
-    name: xrayConfig:
-    runTest {
-      name = "xray-${name}";
-
-      nodes.machine =
-        { pkgs, ... }:
-        {
-          environment.systemPackages = [ pkgs.curl ];
-          services.xray = {
-            enable = true;
-          }
-          // xrayConfig pkgs;
-          services.httpd = {
-            enable = true;
-            adminAddr = "foo@example.org";
-          };
-        };
-
-      testScript = ''
-        start_all()
-
-        machine.wait_for_unit("httpd.service")
-        machine.wait_for_unit("xray.service")
-        machine.wait_for_open_port(80)
-        machine.wait_for_open_port(1080)
-        machine.succeed(
-            "curl --fail --max-time 10 --proxy http://localhost:1080 http://localhost"
-        )
-      '';
-    };
-in
-{
-  settings = makeTest "settings" (_: {
-    settings = xraySettings;
-  });
-  yaml = makeTest "yaml" (pkgs: {
-    settingsFile = (pkgs.formats.yaml { }).generate "xray.yaml" xraySettings;
-  });
-  toml = makeTest "toml" (pkgs: {
-    settingsFile = (pkgs.formats.toml { }).generate "xray.toml" xraySettings;
-  });
-}
diff --git a/nixos/tests/xray/default.nix b/nixos/tests/xray/default.nix
new file mode 100644
index 000000000000..0dd3e2154df8
--- /dev/null
+++ b/nixos/tests/xray/default.nix
@@ -0,0 +1,172 @@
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
+
+  makeDumpTest =
+    name: xrayConfig: expected:
+    runTest {
+      name = "xray-dump-${name}";
+      nodes.machine =
+        { pkgs, ... }:
+        {
+          environment.systemPackages = [ pkgs.xray ];
+          services.xray = {
+            enable = true;
+            package = pkgs.writeShellScriptBin "xray" ''
+              exec ${pkgs.xray}/bin/xray "$@" -dump
+            '';
+          }
+          // xrayConfig pkgs;
+
+          systemd.services.xray.serviceConfig = {
+            Type = "oneshot";
+            StandardOutput = "file:/tmp/xray-output.json";
+          };
+        };
+
+      testScript = ''
+        import json
+
+        def process_output(output, filter=False):
+          loaded = json.loads(output)
+          if filter:
+            loaded = {k: loaded[k] for k in ('inbounds', 'outbounds', 'routing') if k in loaded}
+          return json.dumps(loaded, sort_keys=True)
+
+        start_all()
+        machine.succeed("systemctl start xray.service")
+
+        dumped = machine.succeed("cat /tmp/xray-output.json")
+        expected_dumped = machine.succeed("cat ${expected} | xray run -dump")
+        expected = machine.succeed("cat ${expected}")
+
+
+        # xray adds default fields which makes comparing to the merged result problematic, comparing only inbounds, outbounds and routing
+        assert process_output(dumped, True) == process_output(expected, True), f"Output mismatch!\nGot: {dumped}\nExpected: {expected}"
+
+        # supplimentary: both files were parsed the same, xray will add identical default fields to both of them which makes it unnecessary to filter
+        assert process_output(dumped) == process_output(expected_dumped), f"Output mismatch!\nGot: {dumped}\nExpected: {expected_dumped}"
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
+
+  # Configurations copied verbatism from https://xtls.github.io/en/config/features/multiple.html#configuration-example
+  dump = makeDumpTest "multiple-configs-dump" (_: {
+    settings = { };
+    extraSettingFiles = [
+      ./files/01.json
+      ./files/02.json
+      ./files/03_tail.json
+    ];
+  }) ./files/expected.json;
+}
diff --git a/nixos/tests/xray/files/01.json b/nixos/tests/xray/files/01.json
new file mode 100644
index 000000000000..fce0cd821e46
--- /dev/null
+++ b/nixos/tests/xray/files/01.json
@@ -0,0 +1,19 @@
+{
+  "log": {
+    "loglevel": "warning"
+  },
+  "inbounds": [
+    {
+      "tag": "socks",
+      "protocol": "socks",
+      "listen": "0.0.0.0",
+      "port": 8888
+    }
+  ],
+  "outbounds": [
+    {
+      "tag": "direct",
+      "protocol": "freedom"
+    }
+  ]
+}
diff --git a/nixos/tests/xray/files/02.json b/nixos/tests/xray/files/02.json
new file mode 100644
index 000000000000..d82c5581ac06
--- /dev/null
+++ b/nixos/tests/xray/files/02.json
@@ -0,0 +1,19 @@
+{
+  "log": {
+    "loglevel": "debug"
+  },
+  "inbounds": [
+    {
+      "tag": "socks",
+      "protocol": "socks",
+      "listen": "127.0.0.1",
+      "port": 1080
+    }
+  ],
+  "outbounds": [
+    {
+      "tag": "block",
+      "protocol": "blackhole"
+    }
+  ]
+}
diff --git a/nixos/tests/xray/files/03_tail.json b/nixos/tests/xray/files/03_tail.json
new file mode 100644
index 000000000000..c224494c7508
--- /dev/null
+++ b/nixos/tests/xray/files/03_tail.json
@@ -0,0 +1,8 @@
+{
+  "outbounds": [
+    {
+      "tag": "direct2",
+      "protocol": "freedom"
+    }
+  ]
+}
diff --git a/nixos/tests/xray/files/expected.json b/nixos/tests/xray/files/expected.json
new file mode 100644
index 000000000000..d65b1cd347de
--- /dev/null
+++ b/nixos/tests/xray/files/expected.json
@@ -0,0 +1,27 @@
+{
+  "log": {
+    "loglevel": "debug"
+  },
+  "inbounds": [
+    {
+      "tag": "socks",
+      "protocol": "socks",
+      "listen": "127.0.0.1",
+      "port": 1080
+    }
+  ],
+  "outbounds": [
+    {
+      "tag": "block",
+      "protocol": "blackhole"
+    },
+    {
+      "tag": "direct",
+      "protocol": "freedom"
+    },
+    {
+      "tag": "direct2",
+      "protocol": "freedom"
+    }
+  ]
+}
