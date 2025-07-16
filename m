From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cntlm: fix config generator
Date: Wed, 16 Jul 2025 15:24:16 +0000
Message-ID: <425815.patch.31dc9b41746d@nixpkgs.nixlore.dev>
In-Reply-To: <425815@nixpkgs.nixlore.dev>
References: <425815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425815/commits/31dc9b41746db76ae91554d5572a8fe9efe7ebd2
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the 'Password' config file keyword to a path doesn't work.
Instead, cntlm expects hashed passwords with hashing algorithms based
on the selected authType. The config generator will now actually
facilitate that. See: man cntlm.

For users that don't want hashed passwords in the nix store, the
services.cntlm.configFile option is now available.

services.cntlm.configText has been removed, as its functionality can
easily be replicated with configFile = pkgs.writeText ...
---
 nixos/modules/services/networking/cntlm.nix | 95 +++++++++++++++------
 1 file changed, 68 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/networking/cntlm.nix b/nixos/modules/services/networking/cntlm.nix
index b709af75f0b7..61c76d908f37 100644
--- a/nixos/modules/services/networking/cntlm.nix
+++ b/nixos/modules/services/networking/cntlm.nix
@@ -8,31 +8,56 @@ let
 
   cfg = config.services.cntlm;
 
+  needsPassNTLMv2 = builtins.elem cfg.authType ["NTLMv2"];
+  needsPassNT = builtins.elem cfg.authType ["NTLM2SR" "NT" "NTLM"];
+  needsPassLM = builtins.elem cfg.authType ["NTLM" "LM"];
+
+  buildConfig =
+    pkgs.runCommandNoCC "cntlm.conf" {} ''
+      set -euo pipefail
+      cat ${configPrelude} >$out
+      GENERATED=$(echo "${cfg.password}" | ${pkgs.cntlm}/bin/cntlm \
+        -u ${cfg.username} -d ${cfg.domain} -H)
+
+      ${lib.optionalString needsPassNTLMv2 ''
+        echo "$GENERATED" | grep 'PassNTLMv2 ' >>$out
+      ''}
+      ${lib.optionalString needsPassNT ''
+        echo "$GENERATED" | grep 'PassNT ' >>$out
+      ''}
+      ${lib.optionalString needsPassLM ''
+        echo "$GENERATED" | grep 'PassLM ' >>$out
+      ''}
+    '';
+
+  configPrelude = pkgs.writeText "cntlm-prelude.conf" ''
+    # Cntlm Authentication Proxy Configuration
+    Username ${cfg.username}
+    Domain ${cfg.domain}
+    Auth ${cfg.authType}
+    ${lib.optionalString (cfg.netbios_hostname != "") "Workstation ${cfg.netbios_hostname}"}
+    ${lib.concatMapStrings (entry: "Proxy ${entry}\n") cfg.proxy}
+    ${lib.optionalString (cfg.noproxy != [ ]) "NoProxy ${lib.concatStringsSep ", " cfg.noproxy}"}
+
+    ${lib.concatMapStrings (port: ''
+      Listen ${toString port}
+    '') cfg.port}
+
+    ${cfg.extraConfig}
+  '';
+
   configFile =
-    if cfg.configText != "" then
-      pkgs.writeText "cntlm.conf" ''
-        ${cfg.configText}
-      ''
+    if cfg.configFile != null then
+      cfg.configFile
     else
-      pkgs.writeText "cntlm.conf" ''
-        # Cntlm Authentication Proxy Configuration
-        Username ${cfg.username}
-        Domain ${cfg.domain}
-        Password ${cfg.password}
-        ${lib.optionalString (cfg.netbios_hostname != "") "Workstation ${cfg.netbios_hostname}"}
-        ${lib.concatMapStrings (entry: "Proxy ${entry}\n") cfg.proxy}
-        ${lib.optionalString (cfg.noproxy != [ ]) "NoProxy ${lib.concatStringsSep ", " cfg.noproxy}"}
-
-        ${lib.concatMapStrings (port: ''
-          Listen ${toString port}
-        '') cfg.port}
-
-        ${cfg.extraConfig}
-      '';
-
+      buildConfig;
 in
-
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "services" "cntlm" "configText" ] ''
+      Use services.cntlm.configFile in conjunction with a trivial builder, e.g. writeText
+    '')
+  ];
 
   options.services.cntlm = {
 
@@ -50,10 +75,23 @@ in
       description = "Proxy account domain/workgroup name.";
     };
 
+    authType = lib.mkOption {
+      type = lib.types.enum [
+        "NTLMv2"
+        "NTLM2SR"
+        "NT"
+        "NTLM"
+        "LM"
+      ];
+      description = "Authentication type for the ntlm proxy";
+    };
+
     password = lib.mkOption {
-      default = "/etc/cntlm.password";
       type = lib.types.str;
-      description = "Proxy account password. Note: use chmod 0600 on /etc/cntlm.password for security.";
+      description = ''
+        Proxy account password in plaintext. Will be hashed in accordance with the selected authType.
+        Note that hashed passwords will be world-readable in the Nix store.
+      '';
     };
 
     netbios_hostname = lib.mkOption {
@@ -100,10 +138,13 @@ in
       description = "Additional config appended to the end of the generated {file}`cntlm.conf`.";
     };
 
-    configText = lib.mkOption {
-      type = lib.types.lines;
-      default = "";
-      description = "Verbatim contents of {file}`cntlm.conf`.";
+    configFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      description = ''
+        Path to custom {file}`cntlm.conf`.
+        If unset, the config file will be generated based on the value of other options.
+      '';
     };
 
   };
