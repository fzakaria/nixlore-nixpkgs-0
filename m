From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] nixos/captive-browser: remove the udhcpc wrapper unless required
Date: Mon, 09 Feb 2026 10:41:22 +0000
Message-ID: <488690.patch.e95eb05fdcf8@nixpkgs.nixlore.dev>
In-Reply-To: <488690@nixpkgs.nixlore.dev>
References: <488690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488690/commits/e95eb05fdcf83c86a133a7c6a16890b66b5dc806
X-GitHub-Login: felix-hedenstrom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the udhcpc setcap wrapper unless required as it allows any user
to execute arbitrary commands with the `cap_net_raw` capability.
Additionally, if it *is* required, warn the user and explain how they
can avoid the issue.

Mitigates CVE-2026-25740

https://github.com/NixOS/nixpkgs/security/advisories/GHSA-wc3r-c66x-8xmc

Not-cherry-picked-because: The fix on master simply removes the fallback
entirely.
---
 nixos/modules/programs/captive-browser.nix | 111 +++++++++++++--------
 1 file changed, 69 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/programs/captive-browser.nix b/nixos/modules/programs/captive-browser.nix
index 15c4d6237c01..f9f0f7b1fb25 100644
--- a/nixos/modules/programs/captive-browser.nix
+++ b/nixos/modules/programs/captive-browser.nix
@@ -121,46 +121,73 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
-    environment.systemPackages = [
-      (pkgs.runCommand "captive-browser-desktop-item" { } ''
-        install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*.desktop
-      '')
-      captive-browser-configured
-    ];
-
-    programs.captive-browser.dhcp-dns =
-      let
-        iface =
-          prefixes: optionalString cfg.bindInterface (escapeShellArgs (prefixes ++ [ cfg.interface ]));
-      in
-      mkOptionDefault (
-        if config.networking.networkmanager.enable then
-          "${pkgs.networkmanager}/bin/nmcli dev show ${iface [ ]} | ${pkgs.gnugrep}/bin/fgrep IP4.DNS"
-        else if config.networking.dhcpcd.enable then
-          "${pkgs.dhcpcd}/bin/dhcpcd ${iface [ "-U" ]} | ${pkgs.gnugrep}/bin/fgrep domain_name_servers"
-        else if config.networking.useNetworkd then
-          "${cfg.package}/bin/systemd-networkd-dns ${iface [ ]}"
-        else
-          "${config.security.wrapperDir}/udhcpc --quit --now -f ${iface [ "-i" ]} -O dns --script ${pkgs.writeShellScript "udhcp-script" ''
-            if [ "$1" = bound ]; then
-              echo "$dns"
-            fi
-          ''}"
-      );
-
-    security.wrappers.udhcpc = {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_net_raw+p";
-      source = "${pkgs.busybox}/bin/udhcpc";
-    };
-
-    security.wrappers.captive-browser = mkIf requiresSetcapWrapper {
-      owner = "root";
-      group = "root";
-      capabilities = "cap_net_raw+p";
-      source = "${captive-browser-configured}/bin/captive-browser";
-    };
-  };
+  config = mkIf cfg.enable (
+    lib.mkMerge [
+      {
+        environment.systemPackages = [
+          (pkgs.runCommand "captive-browser-desktop-item" { } ''
+            install -Dm444 -t $out/share/applications ${desktopItem}/share/applications/*.desktop
+          '')
+          captive-browser-configured
+        ];
+
+        programs.captive-browser.dhcp-dns =
+          let
+            iface =
+              prefixes: optionalString cfg.bindInterface (escapeShellArgs (prefixes ++ [ cfg.interface ]));
+          in
+          mkOptionDefault (
+            if config.networking.networkmanager.enable then
+              "${pkgs.networkmanager}/bin/nmcli dev show ${iface [ ]} | ${pkgs.gnugrep}/bin/fgrep IP4.DNS"
+            else if config.networking.dhcpcd.enable then
+              "${pkgs.dhcpcd}/bin/dhcpcd ${iface [ "-U" ]} | ${pkgs.gnugrep}/bin/fgrep domain_name_servers"
+            else if config.networking.useNetworkd then
+              "${cfg.package}/bin/systemd-networkd-dns ${iface [ ]}"
+            else
+              "${config.security.wrapperDir}/udhcpc --quit --now -f ${iface [ "-i" ]} -O dns --script ${pkgs.writeShellScript "udhcp-script" ''
+                if [ "$1" = bound ]; then
+                  echo "$dns"
+                fi
+              ''}"
+          );
+
+        security.wrappers.captive-browser = mkIf requiresSetcapWrapper {
+          owner = "root";
+          group = "root";
+          capabilities = "cap_net_raw+p";
+          source = "${captive-browser-configured}/bin/captive-browser";
+        };
+      }
+      (lib.mkIf (lib.strings.hasPrefix "${config.security.wrapperDir}/udhcpc" cfg.dhcp-dns) {
+        warnings = [
+          ''
+            CVE-2026-25740: The `programs.captive-portal` module is using an insecure udhcpc setcap
+            wrapper to determine your upstream DNS server. This could allow a local attacker to run
+            arbitrary code with the `cap_net_raw` capability.
+
+            To remedy this, you should do one of the following:
+
+            1. Configure `config.programs.captive-browser.dhcp-dns` to something other than the udhcpc
+               wrapper.
+
+            2. Enable one of NetworkManager (`config.networking.networkmanager.enable`), dhcpcd
+               (`config.networking.dhcpcd.enable`), or systemd-networkd
+               (`config.networking.useNetworkd`). Any one of these will allow captive-browser to
+               determine your upstream DNS server without the udhcpc wrapper.
+
+            3. Set `config.programs.captive-browser.enable` to false in your config to disable the
+               captive-browser module entirely.
+
+            See https://github.com/NixOS/nixpkgs/security/advisories/GHSA-wc3r-c66x-8xmc for details.
+          ''
+        ];
+        security.wrappers.udhcpc = {
+          owner = "root";
+          group = "root";
+          capabilities = "cap_net_raw+p";
+          source = "${pkgs.busybox}/bin/udhcpc";
+        };
+      })
+    ]
+  );
 }
