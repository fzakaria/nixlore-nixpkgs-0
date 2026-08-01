From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] modular-services: only emit `ExecReload` when there is a reload command
Date: Sat, 01 Aug 2026 11:31:18 +0000
Message-ID: <548052.patch.1309adc7f34a@nixpkgs.nixlore.dev>
In-Reply-To: <548052@nixpkgs.nixlore.dev>
References: <548052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548052/commits/1309adc7f34a903769edfe175ae7d95544b13073
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.mainExecReload` fell back to `""` when `process.reloadCommand` was
unset, while `systemd.services."".serviceConfig.ExecReload` was defined
unconditionally. `serviceConfig` entries use `unitOption`, which concatenates
definitions only when one of them is a list; two plain strings go through
`mergeEqualOption` instead. So any service setting `ExecReload` through the
systemd escape hatch failed to evaluate, as in `nixosTests.php85.fpm-modular`.
The `""` fallback was also rendered as a bare `ExecReload=` line in every unit
without a reload command, since `attrsToSection` does not filter empty strings.

Default `systemd.mainExecReload` to `process.reloadCommand` itself, which makes
its existing `defaultText` accurate, and guard the definition with `lib.mkIf`,
so the framework leaves `ExecReload` undefined unless there really is a reload
command.

Assisted-by: Claude:claude-opus-5
Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../system/service/systemd/service.nix        | 15 +++++++-----
 nixos/tests/system-services-compliance.nix    | 23 +++++++++++++++++++
 2 files changed, 32 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 9deb732e2a61..76814d419931 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -125,10 +125,13 @@ in
         `%i` (instance), `%t` (runtime directory), and environment variables using
         `''${VAR}` syntax in your command line.
 
-        By default, it is set to {option}`process.reloadCommand` when specified, or an
-        empty string otherwise. Because {option}`process.reloadCommand` is already a
-        command line (not an argument list), it is used verbatim so that references
-        like `$MAINPID` are preserved.
+        By default, it is set to {option}`process.reloadCommand`. Because
+        {option}`process.reloadCommand` is already a command line (not an argument
+        list), it is used verbatim so that references like `$MAINPID` are preserved.
+
+        When {option}`process.reloadCommand` is unset, this option is `null` and no
+        `ExecReload` is emitted; a service may then set
+        `systemd.service.serviceConfig.ExecReload` itself.
 
         To extend {option}`process.reloadCommand` with systemd specifiers, you can append
         to the command line:
@@ -146,7 +149,7 @@ in
         for available specifiers like `%n`, `%i`, `%t`.
       '';
       type = types.nullOr types.str;
-      default = if config.process.reloadCommand != null then config.process.reloadCommand else "";
+      default = config.process.reloadCommand;
       defaultText = lib.literalExpression "config.process.reloadCommand";
     };
 
@@ -207,7 +210,7 @@ in
       # TODO description;
       wantedBy = lib.mkDefault [ "multi-user.target" ];
       serviceConfig = {
-        ExecReload = config.systemd.mainExecReload;
+        ExecReload = lib.mkIf (config.systemd.mainExecReload != null) config.systemd.mainExecReload;
         Type = lib.mkDefault (if config.notificationProtocol.systemd then "notify" else "simple");
         Restart = lib.mkDefault "always";
         RestartSec = lib.mkDefault "5";
diff --git a/nixos/tests/system-services-compliance.nix b/nixos/tests/system-services-compliance.nix
index add3593fd3a8..433a2fb7c629 100644
--- a/nixos/tests/system-services-compliance.nix
+++ b/nixos/tests/system-services-compliance.nix
@@ -81,6 +81,16 @@ let
             process.reloadSignal = "HUP";
           };
         }).config.systemd.services;
+
+      # A service setting `ExecReload` through the systemd escape hatch, without
+      # any `process.reloadCommand` of its own.
+      ownExecReloadUnits =
+        (evalSystemServices {
+          service = {
+            process.argv = [ "${coreutils}/bin/true" ];
+            systemd.service.serviceConfig.ExecReload = "${coreutils}/bin/kill -USR2 $MAINPID";
+          };
+        }).config.systemd.services;
     in
     {
       testDefaultType = {
@@ -97,6 +107,19 @@ let
         expr = reloadUnits.service.serviceConfig.ExecReload;
         expected = "${coreutils}/bin/kill -HUP $MAINPID";
       };
+
+      # Without a reload command, the framework must not define `ExecReload` at
+      # all, so that it neither conflicts with a service-provided definition nor
+      # renders a bare `ExecReload=` line.
+      testNoReloadExecReloadUnset = {
+        expr = defaultUnits.service.serviceConfig ? ExecReload;
+        expected = false;
+      };
+
+      testServiceOwnExecReload = {
+        expr = ownExecReloadUnits.service.serviceConfig.ExecReload;
+        expected = "${coreutils}/bin/kill -USR2 $MAINPID";
+      };
     };
 
   systemdEval = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
