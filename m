From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolved: fix regressions after interface change
Date: Sat, 17 Jan 2026 01:32:51 +0000
Message-ID: <480872.c3762466473@nixpkgs.nixlore.dev>
In-Reply-To: <480872@nixpkgs.nixlore.dev>
References: <480872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480872#issuecomment-3762466473
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using the following patch. If there is interest I can make it a full regression test.

```patch
diff --git a/nixos/tests/systemd-resolved.nix b/nixos/tests/systemd-resolved.nix
index 5d526d46a4db..f72b3340ccc0 100644
--- a/nixos/tests/systemd-resolved.nix
+++ b/nixos/tests/systemd-resolved.nix
@@ -49,8 +49,8 @@
           prefixLength = 64;
         }
       ];
-      services.resolved.enable = true;
-      services.resolved.settings.Resolve.FallbackDNS = [ ];
+      services.resolved.enable = false;
+      #services.resolved.settings.Resolve.FallbackDNS = [ ];
       networking.useNetworkd = true;
       networking.useDHCP = false;
       systemd.network.networks."40-eth0".enable = false;
@@ -62,6 +62,13 @@
         network.enable = true;
         services.resolved.enable = true;
       };
+
+      specialisation.enable = {
+        inheritParentConfig = true;
+        configuration = {
+          services.resolved.enable = lib.mkForce true;
+        };
+      };
     };
 
   testScript =
@@ -69,6 +76,7 @@
     let
       address4 = (lib.head nodes.server.networking.interfaces.eth1.ipv4.addresses).address;
       address6 = (lib.head nodes.server.networking.interfaces.eth1.ipv6.addresses).address;
+      system = nodes.client.system.build.toplevel;
     in
     ''
       start_all()
@@ -86,6 +94,8 @@
       client.switch_root()
 
       client.wait_for_unit("multi-user.target")
+
+      client.succeed("${system}/specialisation/enable/bin/switch-to-configuration switch")
       test_client()
     '';
 }
```
