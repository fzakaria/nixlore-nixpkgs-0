From: "Sighery" <Sighery@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing-relay: add cert and key option
Date: Mon, 05 Oct 2026 13:47:45 +0000
Message-ID: <513794.c5995784464@nixpkgs.nixlore.dev>
In-Reply-To: <513794@nixpkgs.nixlore.dev>
References: <513794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513794#issuecomment-5995784464
X-GitHub-Login: Sighery
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @rhoriguchi, #541149 finally got merged. Sorry about the merge conflicts.

This patch should bypass the merge conflicts:
```diff
diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index c8c54f2f6..958d2b6ad 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -15,9 +15,12 @@ let
   relayOptions = [
     "--keys=${dataDirectory}"
     "--listen=${cfg.listenAddress}:${toString cfg.port}"
-    "--status-srv=${cfg.statusListenAddress}:${toString cfg.statusPort}"
     "--provided-by=${escapeShellArg cfg.providedBy}"
   ]
+  ++ optional (cfg.statusListenAddress == null && cfg.statusPort == null) "--status-srv="
+  ++ optional (
+    cfg.statusListenAddress != null || cfg.statusPort != null
+  ) "--status-srv=${toString cfg.statusListenAddress}:${toString cfg.statusPort}"
   ++ optional (cfg.pools != null) "--pools=${escapeShellArg (concatStringsSep "," cfg.pools)}"
   ++ optional (cfg.globalRateBps != null) "--global-rate=${toString cfg.globalRateBps}"
   ++ optional (cfg.perSessionRateBps != null) "--per-session-rate=${toString cfg.perSessionRateBps}"
@@ -33,7 +36,7 @@ in
       type = types.nullOr types.str;
       default = null;
       description = ''
-        Path to the `cert.pem` file, which will be copied into `dataDirectory`
+        Path to the `cert.pem` file, which will be copied into `dataDirectory`.
       '';
     };
 
@@ -41,7 +44,22 @@ in
       type = types.nullOr types.str;
       default = null;
       description = ''
-        Path to the `key.pem` file, which will be copied into `dataDirectory`
+        Path to the `key.pem` file, which will be copied into `dataDirectory`.
+      '';
+    };
+
+    token = mkOption {
+      type = types.nullOr types.path;
+      default = null;
+      description = ''
+        Path to the file containing the token. This can be used to run private
+        relays.
+
+        ::: {.warning}
+        Since syncthing-relay doesn't support passing the token through a
+        file, the token value will be exposed in clear text in the process
+        list.
+        :::
       '';
     };
 
@@ -59,25 +77,31 @@ in
       default = 22067;
       description = ''
         Port to listen on for relay traffic. This port should be added to
-        `networking.firewall.allowedTCPPorts`.
+        {option}`networking.firewall.allowedTCPPorts`.
       '';
     };
 
     statusListenAddress = mkOption {
-      type = types.str;
+      type = types.nullOr types.str;
       default = "";
       example = "1.2.3.4";
       description = ''
         Address to listen on for serving the relay status API.
+
+        Set {option}`statusPort` and {option}`statusListenAddress` to `null`
+        to disable the status API.
       '';
     };
 
     statusPort = mkOption {
-      type = types.port;
+      type = types.nullOr types.port;
       default = 22070;
       description = ''
         Port to listen on for serving the relay status API. This port should be
-        added to `networking.firewall.allowedTCPPorts`.
+        added to {option}`networking.firewall.allowedTCPPorts`.
+
+        Set {option}`statusPort` and {option}`statusListenAddress` to `null`
+        to disable the status API.
       '';
     };
 
@@ -135,7 +159,9 @@ in
         StateDirectory = baseNameOf dataDirectory;
 
         LoadCredential =
-          optional (cfg.key != null) "key:${cfg.key}" ++ optional (cfg.cert != null) "cert:${cfg.cert}";
+          optional (cfg.token != null) "token:${cfg.token}"
+          ++ optional (cfg.key != null) "key:${cfg.key}"
+          ++ optional (cfg.cert != null) "cert:${cfg.cert}";
 
         Restart = "on-failure";
         ExecStartPre =
@@ -149,8 +175,17 @@ in
                 install -Dm600 "$CREDENTIALS_DIRECTORY/key" ${dataDirectory}/key.pem
               ''}
             ''}";
-        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
       };
+
+      script = ''
+        ${pkgs.syncthing-relay}/bin/strelaysrv \
+          ${optionalString (cfg.token != null) ''-token="$(cat $CREDENTIALS_DIRECTORY/token)"''} \
+          ${concatStringsSep " " relayOptions}
+      '';
     };
   };
+
+  meta.maintainers = with maintainers; [
+    Sighery
+  ];
 }
```
Although seeing as your branch is quite old, you might run into issues just rebasing on top of nixpkgs/master. If you're willing to forego your previous commit and re-do it from scratch, this is the diff with your changes that would apply on top of the latest `master` changes:
```diff
diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index 6f7f3eca6..958d2b6ad 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -32,6 +32,22 @@ in
   options.services.syncthing.relay = {
     enable = mkEnableOption "Syncthing relay service";
 
+    cert = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Path to the `cert.pem` file, which will be copied into `dataDirectory`.
+      '';
+    };
+
+    key = mkOption {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Path to the `key.pem` file, which will be copied into `dataDirectory`.
+      '';
+    };
+
     token = mkOption {
       type = types.nullOr types.path;
       default = null;
@@ -142,9 +158,23 @@ in
         DynamicUser = true;
         StateDirectory = baseNameOf dataDirectory;
 
-        LoadCredential = optional (cfg.token != null) "token:${cfg.token}";
+        LoadCredential =
+          optional (cfg.token != null) "token:${cfg.token}"
+          ++ optional (cfg.key != null) "key:${cfg.key}"
+          ++ optional (cfg.cert != null) "cert:${cfg.cert}";
 
         Restart = "on-failure";
+        ExecStartPre =
+          mkIf (cfg.cert != null || cfg.key != null)
+            "${pkgs.writers.writeBash "syncthing-relay-copy-keys" ''
+              install -dm700 ${dataDirectory}
+              ${optionalString (cfg.cert != null) ''
+                install -Dm644 "$CREDENTIALS_DIRECTORY/cert" ${dataDirectory}/cert.pem
+              ''}
+              ${optionalString (cfg.key != null) ''
+                install -Dm600 "$CREDENTIALS_DIRECTORY/key" ${dataDirectory}/key.pem
+              ''}
+            ''}";
       };
 
       script = ''

```
The diffs are quite big so I made them collapsible details, just click on them to see the diffs. Once the PR is up to date, we can ping the committer that reviewed and merged my PR, hopefully he won't mind.
