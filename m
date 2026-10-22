From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fangfrisch: 1.9.2 -> 1.9.3
Date: Thu, 22 Oct 2026 12:54:05 +0000
Message-ID: <577361.patch.1ae141024528@nixpkgs.nixlore.dev>
In-Reply-To: <577361@nixpkgs.nixlore.dev>
References: <577361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577361/commits/1ae141024528f5d2df5afb89df102b44c3bd0a00
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Contains a breaking change to the urlhaus
It was enabled by default but now requires a api key to work

The module has been changed accordingly

Python tests have been enabled in the package
---
 nixos/modules/services/security/clamav.nix | 161 +++++++++++++++++++--
 nixos/tests/clamav.nix                     |  26 ++++
 pkgs/by-name/fa/fangfrisch/package.nix     |   6 +-
 3 files changed, 176 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/security/clamav.nix b/nixos/modules/services/security/clamav.nix
index a844c4e78db3..94d28a9a603e 100644
--- a/nixos/modules/services/security/clamav.nix
+++ b/nixos/modules/services/security/clamav.nix
@@ -15,11 +15,63 @@ let
     listsAsDuplicateKeys = true;
   };
 
+  # What fangfrisch's configuration parser treats as false (see means_disabled).
+  isFangfrischDisabled =
+    v:
+    v == false
+    || v == 0
+    || (
+      lib.isString v
+      && lib.elem (lib.toLower v) [
+        "0"
+        "disabled"
+        "false"
+        "no"
+        "off"
+      ]
+    );
+
   clamdConfigFile = pkgs.writeText "clamd.conf" (toKeyValue cfg.daemon.settings);
   freshclamConfigFile = pkgs.writeText "freshclam.conf" (toKeyValue cfg.updater.settings);
   fangfrischConfigFile = pkgs.writeText "fangfrisch.conf" ''
     ${lib.generators.toINI { } cfg.fangfrisch.settings}
   '';
+
+  # fangfrisch has no `*_file` settings, so the URLhaus key has to be written into
+  # a runtime copy of the configuration rather than into the store.
+  urlhausAuthKeyFile = cfg.fangfrisch.urlhaus.authKeyFile;
+  useUrlhausAuthKey = cfg.fangfrisch.urlhaus.enable && urlhausAuthKeyFile != null;
+  fangfrischConfig =
+    if useUrlhausAuthKey then "$RUNTIME_DIRECTORY/fangfrisch.conf" else "${fangfrischConfigFile}";
+
+  fangfrischConfigScript = pkgs.writeShellScript "clamav-fangfrisch-config" ''
+    set -euo pipefail
+    umask 0077
+
+    ${lib.getExe pkgs.gawk} -v keyfile="$CREDENTIALS_DIRECTORY/urlhaus-auth-key" '
+      BEGIN {
+        getline auth_key < keyfile
+        close(keyfile)
+      }
+
+      /^\[urlhaus\]$/ {
+        print
+        print "auth_key = " auth_key
+        in_urlhaus = 1
+        next
+      }
+
+      /^\[/ {
+        in_urlhaus = 0
+      }
+
+      in_urlhaus && /^[[:space:]]*auth_key[[:space:]]*=/ {
+        next
+      }
+
+      { print }
+    ' ${fangfrischConfigFile} > ${fangfrischConfig}
+  '';
 in
 {
   imports = [
@@ -136,11 +188,57 @@ in
           type = lib.types.str;
           default = "hourly";
           description = ''
-            How often freshclam is invoked. See {manpage}`systemd.time(7)` for more
+            How often fangfrisch is invoked. See {manpage}`systemd.time(7)` for more
             information about the format.
           '';
         };
 
+        urlhaus = {
+          enable = lib.mkOption {
+            type = lib.types.bool;
+            default = cfg.fangfrisch.urlhaus.authKeyFile != null;
+            defaultText = lib.literalExpression "config.services.clamav.fangfrisch.urlhaus.authKeyFile != null";
+            example = true;
+            description = ''
+              Whether to enable the URLhaus signature provider. This only
+              provides the default for
+              {option}`services.clamav.fangfrisch.settings.urlhaus.enabled`, so an
+              explicit value there wins; enabling the provider here while
+              disabling it in the settings is an evaluation error.
+            '';
+          };
+
+          authKeyFile = lib.mkOption {
+            type = lib.types.nullOr lib.types.path;
+            default = null;
+            example = "/run/secrets/urlhaus-auth-key";
+            description = ''
+              File containing a personal URLhaus authentication key, obtainable
+              from <https://urlhaus.abuse.ch/>. fangfrisch requires such a key
+              since version 1.9.3.
+
+              The file is passed to the service with systemd's `LoadCredential=`
+              and only ever written to a runtime copy of the configuration, never
+              to the Nix store. Setting this enables
+              {option}`services.clamav.fangfrisch.urlhaus.enable`.
+
+              Note that fangfrisch logs the full request URL when a download
+              fails, and the key is part of that URL, so an invalid or expired
+              key ends up in the journal. Keep that in mind when the journal is
+              shipped off-host.
+            '';
+          };
+        };
+
+        sanesecurity = {
+          enable = lib.mkOption {
+            type = lib.types.bool;
+            default = true;
+            example = true;
+            description = "Whether to enable the Sanesecurity signature provider.";
+          };
+        };
+
         settings = lib.mkOption {
           type = lib.types.submodule {
             freeformType =
@@ -163,7 +261,15 @@ in
           description = ''
             fangfrisch configuration. Refer to <https://rseichter.github.io/fangfrisch/#_configuration>,
             for details on supported values.
-            Note that by default urlhaus and sanesecurity are enabled.
+
+            The Sanesecurity provider is enabled by default. The URLhaus provider
+            is enabled when {option}`services.clamav.fangfrisch.urlhaus.authKeyFile`
+            is set. The URLhaus export may exceed fangfrisch's default 10 MiB size
+            limit, in which case `urlhaus.max_size` has to be raised.
+
+            Values set here end up world-readable in the Nix store, so URLhaus
+            keys belong in {option}`services.clamav.fangfrisch.urlhaus.authKeyFile`
+            rather than in `urlhaus.auth_key`.
           '';
         };
       };
@@ -209,6 +315,24 @@ in
         assertion = cfg.clamonacc.enable -> cfg.daemon.enable;
         message = "ClamAV on-access scanner requires ClamAV daemon to operate";
       }
+      {
+        assertion = !cfg.fangfrisch.urlhaus.enable || urlhausAuthKeyFile != null;
+        message = ''
+          The URLhaus provider requires an authentication key. Set
+          services.clamav.fangfrisch.urlhaus.authKeyFile, or disable the provider
+          with services.clamav.fangfrisch.urlhaus.enable = false.
+        '';
+      }
+      {
+        assertion =
+          !cfg.fangfrisch.urlhaus.enable || !(isFangfrischDisabled cfg.fangfrisch.settings.urlhaus.enabled);
+        message = ''
+          services.clamav.fangfrisch.urlhaus.enable is enabled, but
+          services.clamav.fangfrisch.settings.urlhaus.enabled is set to a disabled
+          value. Settings take precedence over the option; remove the settings
+          entry or set services.clamav.fangfrisch.urlhaus.enable = false.
+        '';
+      }
     ];
 
     environment.systemPackages = [ cfg.package ];
@@ -245,9 +369,8 @@ in
       DEFAULT.db_url = lib.mkDefault "sqlite:////var/lib/clamav/fangfrisch_db.sqlite";
       DEFAULT.local_directory = lib.mkDefault stateDir;
       DEFAULT.log_level = lib.mkDefault "INFO";
-      urlhaus.enabled = lib.mkDefault "yes";
-      urlhaus.max_size = lib.mkDefault "2MB";
-      sanesecurity.enabled = lib.mkDefault "yes";
+      urlhaus.enabled = lib.mkDefault (if cfg.fangfrisch.urlhaus.enable then "yes" else "no");
+      sanesecurity.enabled = lib.mkDefault (if cfg.fangfrisch.sanesecurity.enable then "yes" else "no");
     };
 
     environment.etc."clamav/freshclam.conf".source = freshclamConfigFile;
@@ -377,16 +500,24 @@ in
         "clamav-fangfrisch-init.service"
       ];
 
-      serviceConfig = {
-        Type = "oneshot";
-        ExecStart = "${pkgs.fangfrisch}/bin/fangfrisch --conf ${fangfrischConfigFile} refresh";
-        StateDirectory = "clamav";
-        User = clamavUser;
-        Group = clamavGroup;
-        PrivateTmp = "yes";
-        PrivateDevices = "yes";
-        Slice = "system-clamav.slice";
-      };
+      serviceConfig = lib.mkMerge [
+        {
+          Type = "oneshot";
+          ExecStart = "${pkgs.fangfrisch}/bin/fangfrisch --conf ${fangfrischConfig} refresh";
+          StateDirectory = "clamav";
+          User = clamavUser;
+          Group = clamavGroup;
+          PrivateTmp = "yes";
+          PrivateDevices = "yes";
+          Slice = "system-clamav.slice";
+        }
+        (lib.mkIf useUrlhausAuthKey {
+          ExecStartPre = fangfrischConfigScript;
+          LoadCredential = "urlhaus-auth-key:${urlhausAuthKeyFile}";
+          RuntimeDirectory = "clamav-fangfrisch";
+          RuntimeDirectoryMode = "0700";
+        })
+      ];
     };
 
     systemd.timers.clamdscan = lib.mkIf cfg.scanner.enable {
diff --git a/nixos/tests/clamav.nix b/nixos/tests/clamav.nix
index b84a195747e7..0ba25ca18206 100644
--- a/nixos/tests/clamav.nix
+++ b/nixos/tests/clamav.nix
@@ -9,12 +9,23 @@
         daemon.enable = true;
         clamonacc.enable = true;
 
+        fangfrisch = {
+          enable = true;
+          urlhaus.authKeyFile = "/run/secrets/urlhaus-auth-key";
+        };
+
         daemon.settings = {
           OnAccessPrevention = true;
           OnAccessIncludePath = "/opt";
         };
       };
 
+      # fangfrisch loads the URLhaus key from this file via LoadCredential.
+      systemd.tmpfiles.settings."10-urlhaus-auth-key"."/run/secrets".d = { };
+      systemd.tmpfiles.settings."10-urlhaus-auth-key"."/run/secrets/urlhaus-auth-key".f = {
+        mode = "0400";
+      };
+
       # Add the definition for our test file.
       # We cannot download definitions from Internet using freshclam in sandboxed test.
       systemd.tmpfiles.settings."10-eicar"."/var/lib/clamav/test.hdb".L.argument = "${pkgs.runCommand
@@ -36,6 +47,21 @@
 
     machine.wait_for_unit("default.target")
 
+    # The URLhaus key must reach fangfrisch through a systemd credential and a
+    # runtime copy of the configuration, not through the world-readable store.
+    unit = machine.succeed("systemctl cat clamav-fangfrisch.service")
+    assert "LoadCredential=urlhaus-auth-key:/run/secrets/urlhaus-auth-key" in unit
+    assert "--conf $RUNTIME_DIRECTORY/fangfrisch.conf" in unit
+
+    prepare = machine.succeed("systemctl cat clamav-fangfrisch.service | sed -n 's/^ExecStartPre=//p'").strip()
+    store_config = machine.succeed(f"grep -oE '/nix/store/[a-z0-9]+-fangfrisch.conf' {prepare}").strip()
+    assert "test-key" not in machine.succeed(f"cat {store_config}")
+
+    machine.succeed("mkdir -p /tmp/cred /tmp/rt")
+    machine.succeed("echo test-key > /tmp/cred/urlhaus-auth-key")
+    machine.succeed(f"CREDENTIALS_DIRECTORY=/tmp/cred RUNTIME_DIRECTORY=/tmp/rt {prepare}")
+    assert "auth_key = test-key" in machine.succeed("cat /tmp/rt/fangfrisch.conf")
+
     # Write test file into the test directory.
     # This won't trigger ClamAV as it scans on file open.
     machine.succeed("echo CLAMAVTEST > /opt/testfile")
diff --git a/pkgs/by-name/fa/fangfrisch/package.nix b/pkgs/by-name/fa/fangfrisch/package.nix
index e21cdff03bb0..36a91ad0fe07 100644
--- a/pkgs/by-name/fa/fangfrisch/package.nix
+++ b/pkgs/by-name/fa/fangfrisch/package.nix
@@ -8,7 +8,7 @@
   supportSocks ? true,
 }:
 let
-  version = "1.9.2";
+  version = "1.9.3";
 in
 python3.pkgs.buildPythonApplication {
   pname = "fangfrisch";
@@ -19,7 +19,7 @@ python3.pkgs.buildPythonApplication {
     owner = "rseichter";
     repo = "fangfrisch";
     tag = version;
-    hash = "sha256-8upIh9Z+ismvuKcuEe+gJ4W9NLw/Wq15zjFpy8X9yVo=";
+    hash = "sha256-I80ih8vCZVEWJW3wOdHgVCvYg2+Qj/uMhOk5roofv/4=";
   };
 
   nativeBuildInputs = [
@@ -27,6 +27,8 @@ python3.pkgs.buildPythonApplication {
     python3.pkgs.wheel
   ];
 
+  nativeCheckInputs = [ python3.pkgs.pytestCheckHook ];
+
   propagatedBuildInputs =
     with python3.pkgs;
     [
