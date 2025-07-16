From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/cntlm: nix fmt
Date: Wed, 16 Jul 2025 15:24:17 +0000
Message-ID: <425815.patch.3d52aa71a849@nixpkgs.nixlore.dev>
In-Reply-To: <425815@nixpkgs.nixlore.dev>
References: <425815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425815/commits/3d52aa71a849a37b78484dec70be4098d0fd4c17
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/cntlm.nix | 60 +++++++++++----------
 1 file changed, 31 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/services/networking/cntlm.nix b/nixos/modules/services/networking/cntlm.nix
index 61c76d908f37..0568bfe3dde6 100644
--- a/nixos/modules/services/networking/cntlm.nix
+++ b/nixos/modules/services/networking/cntlm.nix
@@ -8,27 +8,33 @@ let
 
   cfg = config.services.cntlm;
 
-  needsPassNTLMv2 = builtins.elem cfg.authType ["NTLMv2"];
-  needsPassNT = builtins.elem cfg.authType ["NTLM2SR" "NT" "NTLM"];
-  needsPassLM = builtins.elem cfg.authType ["NTLM" "LM"];
-
-  buildConfig =
-    pkgs.runCommandNoCC "cntlm.conf" {} ''
-      set -euo pipefail
-      cat ${configPrelude} >$out
-      GENERATED=$(echo "${cfg.password}" | ${pkgs.cntlm}/bin/cntlm \
-        -u ${cfg.username} -d ${cfg.domain} -H)
-
-      ${lib.optionalString needsPassNTLMv2 ''
-        echo "$GENERATED" | grep 'PassNTLMv2 ' >>$out
-      ''}
-      ${lib.optionalString needsPassNT ''
-        echo "$GENERATED" | grep 'PassNT ' >>$out
-      ''}
-      ${lib.optionalString needsPassLM ''
-        echo "$GENERATED" | grep 'PassLM ' >>$out
-      ''}
-    '';
+  needsPassNTLMv2 = builtins.elem cfg.authType [ "NTLMv2" ];
+  needsPassNT = builtins.elem cfg.authType [
+    "NT"
+    "NTLM"
+    "NTLM2SR"
+  ];
+  needsPassLM = builtins.elem cfg.authType [
+    "LM"
+    "NTLM"
+  ];
+
+  buildConfig = pkgs.runCommandNoCC "cntlm.conf" { } ''
+    set -euo pipefail
+    cat ${configPrelude} >$out
+    GENERATED=$(echo "${cfg.password}" | ${pkgs.cntlm}/bin/cntlm \
+      -u ${cfg.username} -d ${cfg.domain} -H)
+
+    ${lib.optionalString needsPassNTLMv2 ''
+      echo "$GENERATED" | grep 'PassNTLMv2 ' >>$out
+    ''}
+    ${lib.optionalString needsPassNT ''
+      echo "$GENERATED" | grep 'PassNT ' >>$out
+    ''}
+    ${lib.optionalString needsPassLM ''
+      echo "$GENERATED" | grep 'PassLM ' >>$out
+    ''}
+  '';
 
   configPrelude = pkgs.writeText "cntlm-prelude.conf" ''
     # Cntlm Authentication Proxy Configuration
@@ -46,11 +52,7 @@ let
     ${cfg.extraConfig}
   '';
 
-  configFile =
-    if cfg.configFile != null then
-      cfg.configFile
-    else
-      buildConfig;
+  configFile = if cfg.configFile != null then cfg.configFile else buildConfig;
 in
 {
   imports = [
@@ -77,11 +79,11 @@ in
 
     authType = lib.mkOption {
       type = lib.types.enum [
-        "NTLMv2"
-        "NTLM2SR"
+        "LM"
         "NT"
         "NTLM"
-        "LM"
+        "NTLM2SR"
+        "NTLMv2"
       ];
       description = "Authentication type for the ntlm proxy";
     };
