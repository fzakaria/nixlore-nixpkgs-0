From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/networkmanager: move backwards compat modules to separate file
Date: Mon, 06 Oct 2025 19:59:49 +0000
Message-ID: <449238.patch.0628e74dee45@nixpkgs.nixlore.dev>
In-Reply-To: <449238@nixpkgs.nixlore.dev>
References: <449238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449238/commits/0628e74dee45dbd774a24442ca57565d10205855
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networkmanager/backwards-compat.nix       | 63 +++++++++++++++++++
 .../networking/networkmanager/default.nix     | 61 +-----------------
 2 files changed, 66 insertions(+), 58 deletions(-)
 create mode 100644 nixos/modules/services/networking/networkmanager/backwards-compat.nix

diff --git a/nixos/modules/services/networking/networkmanager/backwards-compat.nix b/nixos/modules/services/networking/networkmanager/backwards-compat.nix
new file mode 100644
index 000000000000..2a22ca4c3990
--- /dev/null
+++ b/nixos/modules/services/networking/networkmanager/backwards-compat.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  ...
+}:
+{
+  imports = [
+    (lib.mkRenamedOptionModule
+      [ "networking" "networkmanager" "packages" ]
+      [ "networking" "networkmanager" "plugins" ]
+    )
+    (lib.mkRenamedOptionModule
+      [ "networking" "networkmanager" "useDnsmasq" ]
+      [ "networking" "networkmanager" "dns" ]
+    )
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
+      This option was removed in favour of `networking.networkmanager.settings`,
+      which accepts structured nix-code equivalent to the ini
+      and allows for overriding settings.
+      Example patch:
+      ```patch
+         networking.networkmanager = {
+      -    extraConfig = '''
+      -      [main]
+      -      no-auto-default=*
+      -    '''
+      +    settings.main.no-auto-default = "*";
+         };
+      ```
+    '')
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "enableFccUnlock" ] ''
+      This option was removed, because using bundled FCC unlock scripts is risky,
+      might conflict with vendor-provided unlock scripts, and should
+      be a conscious decision on a per-device basis.
+      Instead it's recommended to use the
+      `networking.modemmanager.fccUnlockScripts` option.
+    '')
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "dynamicHosts" ] ''
+      This option was removed because allowing (multiple) regular users to
+      override host entries affecting the whole system opens up a huge attack
+      vector. There seem to be very rare cases where this might be useful.
+      Consider setting system-wide host entries using networking.hosts, provide
+      them via the DNS server in your network, or use environment.etc
+      to add a file into /etc/NetworkManager/dnsmasq.d reconfiguring hostsdir.
+    '')
+    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "firewallBackend" ] ''
+      This option was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
+    '')
+    (lib.mkRenamedOptionModule
+      [ "networking" "networkmanager" "fccUnlockScripts" ]
+      [ "networking" "modemmanager" "fccUnlockScripts" ]
+    )
+    (lib.mkRemovedOptionModule [
+      "networking"
+      "networkmanager"
+      "enableStrongSwan"
+    ] "Pass `pkgs.networkmanager-strongswan` into `networking.networkmanager.plugins` instead.")
+    (lib.mkRemovedOptionModule [
+      "networking"
+      "networkmanager"
+      "enableDefaultPlugins"
+    ] "Configure the required plugins explicitly in `networking.networkmanager.plugins`.")
+  ];
+}
diff --git a/nixos/modules/services/networking/networkmanager/default.nix b/nixos/modules/services/networking/networkmanager/default.nix
index 4ca957ad0507..12218362adcc 100644
--- a/nixos/modules/services/networking/networkmanager/default.nix
+++ b/nixos/modules/services/networking/networkmanager/default.nix
@@ -138,6 +138,9 @@ let
   ];
 in
 {
+  imports = [
+    ./backwards-compat.nix
+  ];
 
   meta = {
     maintainers = lib.teams.freedesktop.members ++ [
@@ -473,64 +476,6 @@ in
     };
   };
 
-  imports = [
-    (lib.mkRenamedOptionModule
-      [ "networking" "networkmanager" "packages" ]
-      [ "networking" "networkmanager" "plugins" ]
-    )
-    (lib.mkRenamedOptionModule
-      [ "networking" "networkmanager" "useDnsmasq" ]
-      [ "networking" "networkmanager" "dns" ]
-    )
-    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "extraConfig" ] ''
-      This option was removed in favour of `networking.networkmanager.settings`,
-      which accepts structured nix-code equivalent to the ini
-      and allows for overriding settings.
-      Example patch:
-      ```patch
-         networking.networkmanager = {
-      -    extraConfig = '''
-      -      [main]
-      -      no-auto-default=*
-      -    '''
-      +    settings.main.no-auto-default = "*";
-         };
-      ```
-    '')
-    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "enableFccUnlock" ] ''
-      This option was removed, because using bundled FCC unlock scripts is risky,
-      might conflict with vendor-provided unlock scripts, and should
-      be a conscious decision on a per-device basis.
-      Instead it's recommended to use the
-      `networking.modemmanager.fccUnlockScripts` option.
-    '')
-    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "dynamicHosts" ] ''
-      This option was removed because allowing (multiple) regular users to
-      override host entries affecting the whole system opens up a huge attack
-      vector. There seem to be very rare cases where this might be useful.
-      Consider setting system-wide host entries using networking.hosts, provide
-      them via the DNS server in your network, or use environment.etc
-      to add a file into /etc/NetworkManager/dnsmasq.d reconfiguring hostsdir.
-    '')
-    (lib.mkRemovedOptionModule [ "networking" "networkmanager" "firewallBackend" ] ''
-      This option was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
-    '')
-    (lib.mkRenamedOptionModule
-      [ "networking" "networkmanager" "fccUnlockScripts" ]
-      [ "networking" "modemmanager" "fccUnlockScripts" ]
-    )
-    (lib.mkRemovedOptionModule [
-      "networking"
-      "networkmanager"
-      "enableStrongSwan"
-    ] "Pass `pkgs.networkmanager-strongswan` into `networking.networkmanager.plugins` instead.")
-    (lib.mkRemovedOptionModule [
-      "networking"
-      "networkmanager"
-      "enableDefaultPlugins"
-    ] "Configure the required plugins explicitly in `networking.networkmanager.plugins`.")
-  ];
-
   ###### implementation
 
   config = lib.mkIf cfg.enable {
