From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/reaction: test plugins
Date: Mon, 26 Oct 2026 17:49:37 +0000
Message-ID: <579314.patch.1a0643d9189d@nixpkgs.nixlore.dev>
In-Reply-To: <579314@nixpkgs.nixlore.dev>
References: <579314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579314/commits/1a0643d9189d72ef7fc9fcd4390620a8ff60ac4c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

replace `machine.sleep(int)` calls with
`machine.sleep(duration=timedelta(seconds=int))`

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 8cddd52d2b727388d040f7478362dcb9c656c49e)
---
 nixos/modules/services/security/reaction.nix |   1 +
 nixos/tests/reaction/basic.nix               |  24 +-
 nixos/tests/reaction/firewall.nix            |   7 +-
 nixos/tests/reaction/plugins.nix             | 386 +++++++++++++++----
 nixos/tests/reaction/settings.nix            |  74 ----
 5 files changed, 345 insertions(+), 147 deletions(-)
 delete mode 100644 nixos/tests/reaction/settings.nix

diff --git a/nixos/modules/services/security/reaction.nix b/nixos/modules/services/security/reaction.nix
index dd0642aa04f3..f9fdcbd80785 100644
--- a/nixos/modules/services/security/reaction.nix
+++ b/nixos/modules/services/security/reaction.nix
@@ -54,6 +54,7 @@ in
               types.submodule (
                 { name, ... }:
                 {
+                  freeformType = settingsFormat.type;
                   options = {
                     enable = mkOption {
                       description = "enable reaction-plugin-${name}";
diff --git a/nixos/tests/reaction/basic.nix b/nixos/tests/reaction/basic.nix
index 2b454723c8b2..7913f243ed7c 100644
--- a/nixos/tests/reaction/basic.nix
+++ b/nixos/tests/reaction/basic.nix
@@ -14,7 +14,16 @@
       settingsFiles = [ "${pkgs.reaction}/share/examples/example.jsonnet" ];
       runAsRoot = false;
     };
-    services.openssh.enable = true;
+    networking.useDHCP = false;
+    services.openssh = {
+      enable = true;
+      hostKeys = [
+        {
+          type = "ed25519";
+          path = "/etc/ssh/ssh_host_ed25519_key";
+        }
+      ];
+    };
     # If not running as root you need to give the reaction user and service the proper permissions
 
     # allows reading journal logs of processess
@@ -31,6 +40,7 @@
   };
 
   nodes.client = _: {
+    networking.useDHCP = false;
     environment.systemPackages = [
       pkgs.sshpass
       pkgs.libressl.nc
@@ -40,19 +50,23 @@
   testScript =
     { nodes, ... }: # py
     ''
-      start_all()
+      from datetime import timedelta
 
       # Wait for everything to be ready.
+      server.start()
       server.wait_for_unit("multi-user.target")
       server.wait_for_unit("reaction")
       server.wait_for_unit("sshd")
 
+      client.start()
+      client.wait_for_unit("multi-user.target")
+
       client_addr = "${(lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address}"
       server_addr = "${(lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address}"
 
       # Verify there is not ban and the port is reachable from the client.
       server.succeed(f"reaction show | grep -q {client_addr} || test $? -eq 1")
-      client.succeed(f"nc -w3 -z {server_addr} 22")
+      client.wait_until_succeeds(f"nc -w3 -z {server_addr} 22")
 
       # Cause authentication failure log entries.
       for _ in range(2):
@@ -66,7 +80,7 @@
         """)
 
       # Verify there is a ban and the port is unreachable from the client.
-      server.sleep(2)
+      server.sleep(duration=timedelta(seconds=2))
       output = server.succeed("reaction show")
       print(output)
       assert client_addr in output, f"client did not get banned, {client_addr}"
@@ -77,7 +91,7 @@
       output = server.succeed("reaction flush")
       print(output)
 
-      client.succeed(f"nc -w3 -z {server_addr} 22")
+      client.wait_until_succeeds(f"nc -w3 -z {server_addr} 22")
     '';
 
   # Debug interactively with:
diff --git a/nixos/tests/reaction/firewall.nix b/nixos/tests/reaction/firewall.nix
index 9286c036a025..28b9e380b4e7 100644
--- a/nixos/tests/reaction/firewall.nix
+++ b/nixos/tests/reaction/firewall.nix
@@ -9,6 +9,7 @@
   nodes.machine =
     { config, pkgs, ... }:
     {
+      networking.useDHCP = false;
       services.reaction = {
         enable = true;
         stopForFirewall = true; # with this enabled restarting firewall will restart reaction
@@ -29,6 +30,8 @@
 
   testScript = # py
     ''
+      from datetime import timedelta
+
       start_all()
 
       machine.wait_for_unit("multi-user.target")
@@ -37,7 +40,7 @@
 
       def check_reaction_in_iptables(context = ""):
         with subtest("check reaction chain exists"):
-          machine.sleep(3)
+          machine.sleep(duration=timedelta(seconds=3))
           output = machine.succeed("iptables -nvL")
           assert "reaction" in output, f"error: reaction chain missing in iptables, {context}"
 
@@ -59,7 +62,7 @@
 
       with subtest("stop reaction manually and verify chains are cleaned up"):
         machine.succeed("systemctl stop reaction")
-        machine.sleep(3)
+        machine.sleep(duration=timedelta(seconds=3))
         output = machine.succeed("iptables -nvL")
         assert "reaction" not in output, "reaction chain still exists after the service was stopped"
 
diff --git a/nixos/tests/reaction/plugins.nix b/nixos/tests/reaction/plugins.nix
index 68bec4408469..48aa33b7f6b7 100644
--- a/nixos/tests/reaction/plugins.nix
+++ b/nixos/tests/reaction/plugins.nix
@@ -6,46 +6,255 @@
 {
   name = "reaction-core-plugins";
 
-  nodes.server = args: {
-    services.reaction = {
-      enable = true;
-      stopForFirewall = false;
-      runAsRoot = false;
-      settings = import ./settings.nix args;
-      /*
-        # NOTE: When runAsRoot is true, disable run0
+  nodes.server =
+    { config, pkgs, ... }:
+    let
+      banFor = name: duration: {
+        ban_ipset = {
+          type = "ipset";
+          options = {
+            set = "reaction-${name}";
+            action = "add";
+          };
+        };
+        ban_nftables = {
+          type = "nftables";
+          options = {
+            set = "reaction-${name}";
+            action = "add";
+          };
+        };
+        notify_virtual = {
+          type = "virtual";
+          options = {
+            send = "banned <ip>";
+            to = "audit";
+          };
+        };
+        ban_httpban = {
+          type = "httpban";
+          options = {
+            set = "banned";
+            action = "add";
+          };
+        };
+        unban_ipset = {
+          after = duration;
+          type = "ipset";
+          options = {
+            set = "reaction-${name}";
+            action = "del";
+          };
+        };
+        unban_nftables = {
+          after = duration;
+          type = "nftables";
+          options = {
+            set = "reaction-${name}";
+            action = "delete";
+          };
+        };
+        unban_virtual = {
+          after = duration;
+          type = "virtual";
+          options = {
+            send = "unbanned <ip>";
+            to = "audit";
+          };
+        };
+        unban_httpban = {
+          after = duration;
+          type = "httpban";
+          options = {
+            set = "banned";
+            action = "delete";
+          };
+        };
+      };
+
+      journalctl = "${config.systemd.package}/bin/journalctl";
+    in
+    {
+      services.nginx = {
+        enable = true;
+        virtualHosts."backend" = {
+          listen = [
+            {
+              addr = "127.0.0.1";
+              port = 8000;
+            }
+          ];
+          locations."/".return = "200 'backend ok'";
+        };
+      };
+
+      services.reaction = {
+        enable = true;
+        stopForFirewall = false;
+        runAsRoot = false;
         settings = {
-          # In the qemu vm `run0 ls` as root prints nothing, so we can't use it
-          # see https://reaction.ppom.me/reference.html#systemd
-          plugins.ipset.systemd = false;
-          plugins.virtual.systemd = false;
+          plugins = {
+            # NOTE: When runAsRoot is true, disable run0
+            # In the qemu vm `run0 ls` as root prints nothing, so we can't use it
+            # see https://reaction.ppom.me/reference.html#systemd
+            /*
+              ipset.systemd = false;
+              virtual.systemd = false;
+            */
+            ipset.enable = true;
+            virtual.enable = true;
+            nftables.enable = true;
+            httpban = {
+              enable = true;
+              options = {
+                socket = {
+                  path = "/run/reaction/httpban.sock";
+                  mode = "777";
+                };
+                downstream_count = 1;
+                upstreams = {
+                  backend = {
+                    host = "127.0.0.1:8000";
+                  };
+                };
+                locations = {
+                  "example.test" = {
+                    case = {
+                      set = "banned";
+                      code = 403;
+                      inline = "Forbidden by reaction";
+                    };
+                    default = {
+                      upstream = "backend";
+                    };
+                  };
+                };
+              };
+            };
+          };
+
+          patterns = {
+            ip = {
+              type = "ip";
+              ipv6mask = 64;
+              ignore = [
+                "127.0.0.1"
+                "::1"
+              ];
+              ignorecidr = [
+                "10.1.1.0/24"
+                "2a01:e0a:b3a:1dd0::/64"
+              ];
+            };
+          };
+
+          streams = {
+            ssh = {
+              cmd = [
+                journalctl
+                "-fn0"
+                "-o"
+                "cat"
+                "-u"
+                "sshd.service"
+              ];
+              filters = {
+                failedlogin = {
+                  regex = [
+                    "authentication failure;.*rhost=<ip>(?: |$)"
+                    "Failed password for .* from <ip> port"
+                    "Invalid user .* from <ip> "
+                    "Connection (?:reset|closed) by invalid user .* <ip> port"
+                  ];
+                  retry = 2;
+                  retryperiod = "6h";
+                  actions = banFor "ssh" "48h";
+                };
+                connectionreset = {
+                  regex = [
+                    "Connection (?:reset|closed) by(?: authenticating user .*)? <ip> port"
+                    "Received disconnect from <ip> port .*[preauth]"
+                    "Timeout before authentication for connection from <ip> to"
+                  ];
+                  retry = 2;
+                  retryperiod = "6h";
+                  actions = banFor "ssh" "48h";
+                };
+              };
+            };
+            audit = {
+              type = "virtual";
+              filters = {
+                log_ban = {
+                  regex = [ "^banned <ip>$" ];
+                  actions = {
+                    write_log = {
+                      cmd = [
+                        "${pkgs.bash}/bin/sh"
+                        "-c"
+                        "echo 'banned <ip>' >> /var/lib/reaction/virtual.log"
+                      ];
+                    };
+                  };
+                };
+                log_unban = {
+                  regex = [ "^unbanned <ip>$" ];
+                  actions = {
+                    write_log = {
+                      cmd = [
+                        "${pkgs.bash}/bin/sh"
+                        "-c"
+                        "echo 'unbanned <ip>' >> /var/lib/reaction/virtual.log"
+                      ];
+                    };
+                  };
+                };
+              };
+            };
+          };
         };
+      };
+
+      /*
+        NOTE:
+          - if reaction is run as non-root, the plugins need these capabilities, remove these if runAsRoot is true
+          - CAP_DAC_READ_SEARCH is for journalctl for accessing ssh logs
+          - useful tools: capable (from package bcc), captree, getpcaps (from libpcap)
       */
-    };
-    /*
-      NOTE:
-        - if reaction is run as non-root, the plugins need these capabilities, remove these if runAsRoot is true
-        - CAP_DAC_READ_SEARCH is for journalctl for accessing ssh logs
-        - useful tools: capable (from package bcc), captree, getpcaps (from libpcap)
-    */
-    systemd.services.reaction.serviceConfig = {
-      CapabilityBoundingSet = [
-        "CAP_NET_ADMIN"
-        "CAP_NET_RAW"
-        "CAP_DAC_READ_SEARCH"
-      ];
-      AmbientCapabilities = [
-        "CAP_NET_ADMIN"
-        "CAP_NET_RAW"
-        "CAP_DAC_READ_SEARCH"
+      systemd.services.reaction.serviceConfig = {
+        CapabilityBoundingSet = [
+          "CAP_NET_ADMIN"
+          "CAP_NET_RAW"
+          "CAP_DAC_READ_SEARCH"
+        ];
+        AmbientCapabilities = [
+          "CAP_NET_ADMIN"
+          "CAP_NET_RAW"
+          "CAP_DAC_READ_SEARCH"
+        ];
+      };
+
+      networking.useDHCP = false;
+      services.openssh = {
+        enable = true;
+        hostKeys = [
+          {
+            type = "ed25519";
+            path = "/etc/ssh/ssh_host_ed25519_key";
+          }
+        ];
+      };
+      users.users.nixos.isNormalUser = true; # neeeded to establish a ssh connection, by default root login is succeeding without any password
+
+      environment.systemPackages = [
+        pkgs.curl
+        pkgs.ipset
+        pkgs.nftables
       ];
     };
-    services.openssh.enable = true;
-
-    users.users.nixos.isNormalUser = true; # neeeded to establish a ssh connection, by default root login is succeeding without any password
-  };
 
   nodes.client = _: {
+    networking.useDHCP = false;
     environment.systemPackages = [
       pkgs.sshpass
       pkgs.libressl.nc
@@ -55,44 +264,89 @@
   testScript =
     { nodes, ... }: # py
     ''
-      start_all()
-
-      # Wait for everything to be ready.
+      server.start()
       server.wait_for_unit("multi-user.target")
-      server.wait_for_unit("reaction")
-      server.wait_for_unit("sshd")
+      server.wait_for_unit("reaction.service")
+      server.wait_for_unit("sshd.service")
+      server.wait_for_unit("nginx.service")
+      server.wait_for_file("/run/reaction/httpban.sock")
+
+      client.start()
+      client.wait_for_unit("multi-user.target")
 
       client_addr = "${(lib.head nodes.client.networking.interfaces.eth1.ipv4.addresses).address}"
       server_addr = "${(lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address}"
 
-      # Verify there is not ban and the port is reachable from the client.
-      server.succeed(f"reaction show | grep -q {client_addr} || test $? -eq 1")
-      client.succeed(f"nc -w3 -z {server_addr} 22")
-
-      # Cause authentication failure log entries.
-      for _ in range(2):
-        client.fail(f"""
-          sshpass -p 'wrongpassword' \
-            ssh -o StrictHostKeyChecking=no \
-              -o User=nixos \
-              -o ServerAliveInterval=1 \
-              -o ServerAliveCountMax=2 \
-              {server_addr}
-        """)
-
-      # Verify there is a ban and the port is unreachable from the client.
-      server.sleep(2)
-      output = server.succeed("reaction show")
-      print(output)
-      assert client_addr in output, f"client did not get banned, {client_addr}"
-
-      client.fail(f"nc -w3 -z {server_addr} 22")
-
-      # Check that unbanning works
-      output = server.succeed("reaction flush")
-      print(output)
-
-      client.succeed(f"nc -w3 -z {server_addr} 22")
+      def curl_httpban(ip):
+        return server.succeed(
+          f"curl -s -w '\\nHTTP_CODE:%{{http_code}}' --unix-socket /run/reaction/httpban.sock -H 'Host: example.test' -H 'X-Forwarded-For: {ip}' http://example.test/"
+        )
+
+      with subtest("initial state before bans"):
+        server.succeed("nft list table inet reaction")
+        server.succeed("nft list set inet reaction reaction-sshv4")
+        server.succeed(f"reaction show | grep -q {client_addr} || test $? -eq 1")
+
+        client.wait_until_succeeds(f"nc -w3 -z {server_addr} 22")
+
+        output = curl_httpban(client_addr)
+        assert "backend ok" in output and "HTTP_CODE:200" in output
+
+      with subtest("trigger bans via authentication failure"):
+        for _ in range(2):
+          client.fail(f"""
+            sshpass -p 'wrongpassword' \
+              ssh -o StrictHostKeyChecking=no \
+                -o User=nixos \
+                -o ServerAliveInterval=2 \
+                -o ServerAliveCountMax=3 \
+                {server_addr}
+          """)
+        server.wait_until_succeeds(f"reaction show | grep -q {client_addr}")
+        output = server.succeed("reaction show")
+        print(output)
+        assert client_addr in output, f"client did not get banned, {client_addr}"
+
+      with subtest("verify all plugins applied the ban"):
+        # 1. ipset plugin
+        server.wait_until_succeeds(f"ipset list reaction-sshv4 | grep -q {client_addr}")
+
+        # 2. nftables plugin
+        server.wait_until_succeeds(f"nft list set inet reaction reaction-sshv4 | grep -q {client_addr}")
+
+        # 3. virtual plugin
+        server.wait_until_succeeds(f"grep -q 'banned {client_addr}' /var/lib/reaction/virtual.log")
+
+        # 4. httpban plugin
+        output = curl_httpban(client_addr)
+        assert "Forbidden by reaction" in output and "HTTP_CODE:403" in output
+
+        # Non-banned IP still passes through httpban
+        output = curl_httpban("192.168.1.99")
+        assert "backend ok" in output and "HTTP_CODE:200" in output
+
+        # Verify there is a ban and the port is unreachable from the client.
+        client.fail(f"nc -w3 -z {server_addr} 22")
+
+      with subtest("check that unbanning works"):
+        server.succeed("reaction flush")
+
+        # 1. ipset cleared
+        server.wait_until_fails(f"ipset list reaction-sshv4 | grep -q {client_addr}")
+
+        # 2. nftables set cleared
+        server.wait_until_fails(f"nft list set inet reaction reaction-sshv4 | grep -q {client_addr}")
+
+        # 3. virtual plugin unban event
+        server.wait_until_succeeds(f"grep -q 'unbanned {client_addr}' /var/lib/reaction/virtual.log")
+
+        # 4. httpban cleared
+        server.wait_until_succeeds(
+          f"curl -s -f --unix-socket /run/reaction/httpban.sock -H 'Host: example.test' -H 'X-Forwarded-For: {client_addr}' http://example.test/ | grep 'backend ok'"
+        )
+
+        # Check we are unbanned
+        client.wait_until_succeeds(f"nc -w3 -z {server_addr} 22")
     '';
 
   # Debug interactively with:
diff --git a/nixos/tests/reaction/settings.nix b/nixos/tests/reaction/settings.nix
deleted file mode 100644
index c342f4384f78..000000000000
--- a/nixos/tests/reaction/settings.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{ config, ... }:
-let
-  banFor = name: duration: {
-    ban = {
-      type = "ipset";
-      options = {
-        set = "reaction-${name}";
-        action = "add";
-      };
-    };
-    unban = {
-      after = duration;
-      type = "ipset";
-      options = {
-        set = "reaction-${name}";
-        action = "del";
-      };
-    };
-  };
-
-  journalctl = "${config.systemd.package}/bin/journalctl";
-in
-{
-  patterns = {
-    ip = {
-      type = "ip";
-      ipv6mask = 64;
-      ignore = [
-        "127.0.0.1"
-        "::1"
-      ];
-      ignorecidr = [
-        "10.1.1.0/24"
-        "2a01:e0a:b3a:1dd0::/64"
-      ];
-    };
-  };
-
-  streams = {
-    ssh = {
-      cmd = [
-        journalctl
-        "-fn0"
-        "-o"
-        "cat"
-        "-u"
-        "sshd.service"
-      ];
-      filters = {
-        failedlogin = {
-          regex = [
-            "authentication failure;.*rhost=<ip>(?: |$)"
-            "Failed password for .* from <ip> port"
-            "Invalid user .* from <ip> "
-            "Connection (?:reset|closed) by invalid user .* <ip> port"
-          ];
-          retry = 2;
-          retryperiod = "6h";
-          actions = banFor "ssh" "48h";
-        };
-        connectionreset = {
-          regex = [
-            "Connection (?:reset|closed) by(?: authenticating user .*)? <ip> port"
-            "Received disconnect from <ip> port .*[preauth]"
-            "Timeout before authentication for connection from <ip> to"
-          ];
-          retry = 2;
-          retryperiod = "6h";
-          actions = banFor "sshreset" "48h";
-        };
-      };
-    };
-  };
-}
