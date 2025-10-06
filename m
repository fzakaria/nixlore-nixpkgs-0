From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/networkmanager: commonify nameserver module options
Date: Mon, 06 Oct 2025 19:59:51 +0000
Message-ID: <449238.patch.87b68bf84f3b@nixpkgs.nixlore.dev>
In-Reply-To: <449238@nixpkgs.nixlore.dev>
References: <449238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449238/commits/87b68bf84f3b93c633d3db3600a5eb94e93cf488
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/networkmanager/default.nix     | 42 +------------
 .../networking/networkmanager/nameservers.nix | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+), 41 deletions(-)
 create mode 100644 nixos/modules/services/networking/networkmanager/nameservers.nix

diff --git a/nixos/modules/services/networking/networkmanager/default.nix b/nixos/modules/services/networking/networkmanager/default.nix
index c00255df7cf3..a8b27dc64c56 100644
--- a/nixos/modules/services/networking/networkmanager/default.nix
+++ b/nixos/modules/services/networking/networkmanager/default.nix
@@ -51,25 +51,6 @@ let
     });
   '';
 
-  ns = xs: pkgs.writeText "nameservers" (lib.concatStrings (map (s: "nameserver ${s}\n") xs));
-
-  overrideNameserversScript = pkgs.writeScript "02overridedns" ''
-    #!/bin/sh
-    PATH=${
-      lib.makeBinPath [
-        pkgs.gnused
-        pkgs.gnugrep
-        pkgs.coreutils
-      ]
-    }
-    tmp=$(mktemp)
-    sed '/nameserver /d' /etc/resolv.conf > $tmp
-    grep 'nameserver ' /etc/resolv.conf | \
-      grep -vf ${ns (cfg.appendNameservers ++ cfg.insertNameservers)} > $tmp.ns
-    cat $tmp ${ns cfg.insertNameservers} $tmp.ns ${ns cfg.appendNameservers} > /etc/resolv.conf
-    rm -f $tmp $tmp.ns
-  '';
-
   dispatcherTypesSubdirMap = {
     basic = "";
     pre-up = "pre-up.d/";
@@ -95,6 +76,7 @@ in
     ./backwards-compat.nix
 
     ./mac-address.nix
+    ./nameservers.nix
   ];
 
   meta = {
@@ -240,24 +222,6 @@ in
         '';
       };
 
-      appendNameservers = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        default = [ ];
-        description = ''
-          A list of name servers that should be appended
-          to the ones configured in NetworkManager or received by DHCP.
-        '';
-      };
-
-      insertNameservers = lib.mkOption {
-        type = lib.types.listOf lib.types.str;
-        default = [ ];
-        description = ''
-          A list of name servers that should be inserted before
-          the ones configured in NetworkManager or received by DHCP.
-        '';
-      };
-
       wifi = {
         backend = lib.mkOption {
           type = lib.types.enum [
@@ -451,9 +415,6 @@ in
         }
       ) cfg.plugins
     )
-    // lib.optionalAttrs (cfg.appendNameservers != [ ] || cfg.insertNameservers != [ ]) {
-      "NetworkManager/dispatcher.d/02overridedns".source = overrideNameserversScript;
-    }
     // lib.listToAttrs (
       lib.imap1 (i: s: {
         name = "NetworkManager/dispatcher.d/${
@@ -515,7 +476,6 @@ in
       wantedBy = [ "multi-user.target" ];
       restartTriggers = [
         configFile
-        overrideNameserversScript
       ];
 
       # useful binaries for user-specified hooks
diff --git a/nixos/modules/services/networking/networkmanager/nameservers.nix b/nixos/modules/services/networking/networkmanager/nameservers.nix
new file mode 100644
index 000000000000..311791cef78b
--- /dev/null
+++ b/nixos/modules/services/networking/networkmanager/nameservers.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.networking.networkmanager;
+
+  mkNameserverOption =
+    {
+      docSnippet,
+    }:
+    lib.mkOption {
+      default = [];
+      description = ''
+        A list of name servers that should be ${docSnippet}
+        the ones configured in NetworkManager or received by DHCP.
+      '';
+
+      type = lib.types.listOf lib.types.str;
+    };
+
+  ns = xs: pkgs.writeText "nameservers" (lib.concatStrings (map (s: "nameserver ${s}\n") xs));
+
+  overrideScript = pkgs.writeShellScript "02overridedns" ''
+    PATH="${lib.makeBinPath [
+      pkgs.coreutils
+      pkgs.gnugrep
+      pkgs.gnused
+    ]}"
+
+    tmp=$(mktemp)
+    sed '/nameserver /d' /etc/resolv.conf > $tmp
+    grep 'nameserver ' /etc/resolv.conf | \
+      grep -vf ${ns (cfg.appendNameservers ++ cfg.insertNameservers)} > $tmp.ns
+    cat $tmp ${ns cfg.insertNameservers} $tmp.ns ${ns cfg.appendNameservers} > /etc/resolv.conf
+    rm -f $tmp $tmp.ns
+  '';
+in
+{
+  options = {
+    networking.networkmanager = {
+      appendNameservers = mkNameserverOption {
+        docSnippet = "appended to";
+      };
+
+      insertNameservers = mkNameserverOption {
+        docSnippet = "inserted before";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.etc = lib.mkIf (cfg.appendNameservers != [] || cfg.insertNameservers != []) {
+      "NetworkManager/dispatcher.d/02overridedns".source = overrideScript;
+    };
+
+    systemd.services.NetworkManager-dispatcher = {
+      restartTriggers = [ overrideScript ];
+    };
+  };
+}
