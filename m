From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/ghostunnel, ghostunnel.services: enable landlock
Date: Wed, 25 Nov 2026 18:29:31 +0000
Message-ID: <593212.patch.8a557ba9c042@nixpkgs.nixlore.dev>
In-Reply-To: <593212@nixpkgs.nixlore.dev>
References: <593212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593212/commits/8a557ba9c042b671997aa397e355a63c611ef2d0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the new `--landlock-allow-read` flag, the landlock sandbox can read
the store, so the workaround is no longer needed.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 doc/release-notes/rl-2611.section.md          |  6 ++
 .../manual/release-notes/rl-2611.section.md   |  6 ++
 .../services/networking/ghostunnel.nix        | 43 ++++++++--
 nixos/tests/ghostunnel-modular/default.nix    | 82 ++++++++++++++++++-
 nixos/tests/ghostunnel/default.nix            | 73 ++++++++++++++++-
 pkgs/by-name/gh/ghostunnel/package.nix        |  5 +-
 pkgs/by-name/gh/ghostunnel/service.nix        | 40 ++++++++-
 7 files changed, 242 insertions(+), 13 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 1b408361c13f..85485ee70117 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -461,6 +461,12 @@
 
 - `qlcplus` has been updated to 5.2.2 and now uses its new Qt 6 based interface.
 
+- The `ghostunnel` modular service now runs ghostunnel in its landlock sandbox, which limits the files and network ports that the process can use.
+  The service stops if ghostunnel cannot set up the sandbox, where ghostunnel itself would run without it.
+  This also stops services that use PKCS#11, and services on a kernel without landlock, for example in a container. For these, set `ghostunnel.landlock` to `"best-effort"` or `"disabled"`.
+  If the service needs to read files outside the sandbox, add `--landlock-allow-read=<directory>` to `ghostunnel.extraArguments`.
+  For other access outside the sandbox, set `ghostunnel.landlock` to `"disabled"`.
+
 - `chicken` and `eggDerivation` now produce multi-output derivations for storing runtime artifacts separate from build-time artifacts.
 
 - `fetchNupkgs` will now show a warning during evaluation when fetching a package that should be referenced from a dotnet-sdk in nixpkgs.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index beb80d4e5df6..b59078d5848f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -284,6 +284,12 @@
 - `immich-public-proxy` has been updated to 4.x, which requires Immich 3.0.0 or newer and no longer reads some old config keys.
   Check [`services.immich-public-proxy.settings`](#opt-services.immich-public-proxy.settings) against the [upstream upgrade notes](https://docs.ipp.nz/upgrading#upgrading-to-4-0).
 
+- [`services.ghostunnel`](#opt-services.ghostunnel.enable) servers now run in ghostunnel's landlock sandbox, which limits the files and network ports that the process can use.
+  A server stops if it cannot set up the sandbox, where ghostunnel itself would run without it.
+  This also stops servers that use PKCS#11, and servers on a kernel without landlock, for example in a container. For these, set [](#opt-services.ghostunnel.servers._name_.landlock) to `"best-effort"` or `"disabled"`.
+  If a server needs to read files outside the sandbox, add `--landlock-allow-read=<directory>` to [](#opt-services.ghostunnel.servers._name_.extraArguments).
+  For other access outside the sandbox, set [](#opt-services.ghostunnel.servers._name_.landlock) to `"disabled"`.
+
 - `services.music-assistant` no longer ships the service API credentials that upstream bundles
   only in its official release builds. Providers that rely on them (`spotify`, `qobuz`,
   `apple_music`, `theaudiodb`, `fanarttv`) no longer work out of the box. Register your own
diff --git a/nixos/modules/services/networking/ghostunnel.nix b/nixos/modules/services/networking/ghostunnel.nix
index 815118ac3d38..00ed2a3d463e 100644
--- a/nixos/modules/services/networking/ghostunnel.nix
+++ b/nixos/modules/services/networking/ghostunnel.nix
@@ -20,6 +20,13 @@ let
 
   mainCfg = config.services.ghostunnel;
 
+  landlockArguments = rec {
+    # Many paths in /etc are symlinks into the store.
+    best-effort = [ "--landlock-allow-read=${builtins.storeDir}" ];
+    required = best-effort ++ [ "--require-landlock" ];
+    disabled = [ "--disable-landlock" ];
+  };
+
   module =
     { config, name, ... }:
     {
@@ -143,6 +150,34 @@ let
           default = false;
         };
 
+        landlock = mkOption {
+          description = ''
+            Whether ghostunnel runs in its landlock sandbox, which limits the
+            files and network ports that the process can use.
+
+            - `"required"`: ghostunnel exits if it cannot set up the sandbox.
+            - `"best-effort"`: if ghostunnel cannot set up the sandbox, it logs
+              a warning and runs without it. Ghostunnel does this by default.
+            - `"disabled"`: ghostunnel runs without the sandbox.
+
+            On a kernel with an older landlock version, the sandbox lacks some
+            restrictions. Ghostunnel then logs a warning and runs, also with
+            `"required"`. With PKCS#11, ghostunnel runs without the sandbox, so
+            `"required"` does not work with it.
+
+            The sandbox can read the Nix store, because many paths in `/etc`
+            are symlinks into it. To allow another directory, add
+            `--landlock-allow-read=DIR` to
+            [](#opt-services.ghostunnel.servers._name_.extraArguments).
+          '';
+          type = types.enum [
+            "required"
+            "best-effort"
+            "disabled"
+          ];
+          default = "required";
+        };
+
         # Definitions to apply at the root of the NixOS configuration.
         atRoot = mkOption {
           internal = true;
@@ -192,12 +227,8 @@ let
               ++ optional (config.cacert != null) "cacert:${config.cacert}";
           };
           script = concatStringsSep " " (
-            [
-              "${mainCfg.package}/bin/ghostunnel"
-              # ghostunnel's landlock rules don't like reading the CA certs from /etc
-              # because they are links to /nix/store, which isn't part of its rules
-              "--disable-landlock"
-            ]
+            [ "${mainCfg.package}/bin/ghostunnel" ]
+            ++ landlockArguments.${config.landlock}
             ++ optional (config.keystore != null) "--keystore=$CREDENTIALS_DIRECTORY/keystore"
             ++ optional (config.cert != null) "--cert=$CREDENTIALS_DIRECTORY/cert"
             ++ optional (config.key != null) "--key=$CREDENTIALS_DIRECTORY/key"
diff --git a/nixos/tests/ghostunnel-modular/default.nix b/nixos/tests/ghostunnel-modular/default.nix
index 92df955ef884..7d4abff80eb7 100644
--- a/nixos/tests/ghostunnel-modular/default.nix
+++ b/nixos/tests/ghostunnel-modular/default.nix
@@ -39,6 +39,44 @@
             unsafeTarget = true;
           };
         };
+        # A service for each value of the landlock option.
+        system.services."ghostunnel-required-missing-path" = {
+          imports = [ pkgs.ghostunnel.services.default ];
+          ghostunnel = {
+            listen = "localhost:2443";
+            cert = "/root/service-cert.pem";
+            key = "/root/service-key.pem";
+            disableAuthentication = true;
+            target = "backend:80";
+            unsafeTarget = true;
+            extraArguments = [ "--landlock-allow-read=/missing" ];
+          };
+        };
+        system.services."ghostunnel-best-effort-missing-path" = {
+          imports = [ pkgs.ghostunnel.services.default ];
+          ghostunnel = {
+            listen = "localhost:3443";
+            cert = "/root/service-cert.pem";
+            key = "/root/service-key.pem";
+            disableAuthentication = true;
+            target = "backend:80";
+            unsafeTarget = true;
+            landlock = "best-effort";
+            extraArguments = [ "--landlock-allow-read=/missing" ];
+          };
+        };
+        system.services."ghostunnel-disabled" = {
+          imports = [ pkgs.ghostunnel.services.default ];
+          ghostunnel = {
+            listen = "localhost:4443";
+            cert = "/root/service-cert.pem";
+            key = "/root/service-key.pem";
+            disableAuthentication = true;
+            target = "backend:80";
+            unsafeTarget = true;
+            landlock = "disabled";
+          };
+        };
         networking.firewall.allowedTCPPorts = [
           443
           1443
@@ -101,9 +139,11 @@
 
     # The servers start before the certificates are copied, and retry only
     # every 5 seconds. Restart them now that the files exist.
-    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-plain-old ghostunnel-client-cert")
+    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-plain-old ghostunnel-client-cert ghostunnel-required-missing-path ghostunnel-best-effort-missing-path ghostunnel-disabled")
     service.wait_for_open_port(443)
     service.wait_for_open_port(1443)
+    service.wait_for_open_port(3443)
+    service.wait_for_open_port(4443)
 
     # Check assumptions before the real test
     client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
@@ -117,6 +157,46 @@
     # Client can authenticate with certificate
     client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cert /root/client-cert.pem --key /root/client-key.pem --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
 
+    # Each server has set up its landlock sandbox. Ghostunnel logs its
+    # landlock messages before it listens, so after the requests above the
+    # journal has all of them.
+    failures = [
+      "unable to set up landlock",
+      # Without landlock, ghostunnel exits with this message. Without landlock
+      # network rules, it logs this message as a note and runs without them.
+      "kernel does not support landlock",
+      # Below ABI 6, the sandbox lacks some restrictions.
+      "the landlock sandbox is incomplete",
+    ]
+    for failure in failures:
+      # Sanity check: message occurs in source, so it can plausibly be logged.
+      cmd(f"${hostPkgs.gnugrep}/bin/grep --recursive --quiet --fixed-strings '{failure}' ${hostPkgs.srcOnly hostPkgs.ghostunnel}")
+    setup = "setting up landlock rules to limit process privileges"
+    service.succeed("journalctl --sync")
+    for unit in ["ghostunnel-plain-old", "ghostunnel-client-cert"]:
+      invocation = service.succeed(f"systemctl show --property InvocationID --value {unit}").strip()
+      journal = f"journalctl _SYSTEMD_INVOCATION_ID={invocation}"
+      service.succeed(f"{journal} --grep '{setup}'")
+      for failure in failures:
+        # journalctl exits with 1 when no entry matches, and also on errors.
+        # An error also fails the grep above, which reads the same journal.
+        service.succeed(f"rc=0; {journal} --grep '{failure}' || rc=$?; test $rc = 1")
+
+    def grep_journal(unit, needle):
+      return f"journalctl --unit {unit} --output cat | grep --fixed-strings '{needle}'"
+
+    missing_path_error = 'unable to set up landlock: populating ruleset for "/missing" with access {read_file,read_dir}: open: no such file or directory'
+
+    # "required" exits.
+    service.wait_until_succeeds(grep_journal("ghostunnel-required-missing-path", f"error: {missing_path_error}"))
+
+    # "best-effort" runs without the sandbox, which is why it listens.
+    service.succeed(grep_journal("ghostunnel-best-effort-missing-path", f"warning: {missing_path_error}"))
+
+    # "disabled" does not set up the sandbox. grep exits with 1 when no line
+    # matches. The servers above share the needle, so a typo fails there.
+    service.succeed(f"rc=0; {grep_journal('ghostunnel-disabled', setup)} || rc=$?; test $rc = 1")
+
     # Client must authenticate with certificate
     client.fail("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
   '';
diff --git a/nixos/tests/ghostunnel/default.nix b/nixos/tests/ghostunnel/default.nix
index 0b0afad5f9f3..945b0102bb9c 100644
--- a/nixos/tests/ghostunnel/default.nix
+++ b/nixos/tests/ghostunnel/default.nix
@@ -33,6 +33,35 @@
           allowCN = [ "client" ];
           unsafeTarget = true;
         };
+        # A server for each value of the landlock option.
+        services.ghostunnel.servers."required-missing-path" = {
+          listen = "localhost:2443";
+          cert = "/root/service-cert.pem";
+          key = "/root/service-key.pem";
+          disableAuthentication = true;
+          target = "backend:80";
+          unsafeTarget = true;
+          extraArguments = "--landlock-allow-read=/missing";
+        };
+        services.ghostunnel.servers."best-effort-missing-path" = {
+          listen = "localhost:3443";
+          cert = "/root/service-cert.pem";
+          key = "/root/service-key.pem";
+          disableAuthentication = true;
+          target = "backend:80";
+          unsafeTarget = true;
+          landlock = "best-effort";
+          extraArguments = "--landlock-allow-read=/missing";
+        };
+        services.ghostunnel.servers."disabled" = {
+          listen = "localhost:4443";
+          cert = "/root/service-cert.pem";
+          key = "/root/service-key.pem";
+          disableAuthentication = true;
+          target = "backend:80";
+          unsafeTarget = true;
+          landlock = "disabled";
+        };
         networking.firewall.allowedTCPPorts = [
           443
           1443
@@ -95,9 +124,11 @@
 
     # The servers start before the certificates are copied, and can reach
     # systemd's start limit before then. Restart them now that the files exist.
-    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-server-plain-old ghostunnel-server-client-cert")
+    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-server-plain-old ghostunnel-server-client-cert ghostunnel-server-required-missing-path ghostunnel-server-best-effort-missing-path ghostunnel-server-disabled")
     service.wait_for_open_port(443)
     service.wait_for_open_port(1443)
+    service.wait_for_open_port(3443)
+    service.wait_for_open_port(4443)
 
     # Check assumptions before the real test
     client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
@@ -111,6 +142,46 @@
     # Client can authenticate with certificate
     client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cert /root/client-cert.pem --key /root/client-key.pem --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
 
+    # Each server has set up its landlock sandbox. Ghostunnel logs its
+    # landlock messages before it listens, so after the requests above the
+    # journal has all of them.
+    failures = [
+      "unable to set up landlock",
+      # Without landlock, ghostunnel exits with this message. Without landlock
+      # network rules, it logs this message as a note and runs without them.
+      "kernel does not support landlock",
+      # Below ABI 6, the sandbox lacks some restrictions.
+      "the landlock sandbox is incomplete",
+    ]
+    for failure in failures:
+      # Sanity check: message occurs in source, so it can plausibly be logged.
+      cmd(f"${hostPkgs.gnugrep}/bin/grep --recursive --quiet --fixed-strings '{failure}' ${hostPkgs.srcOnly hostPkgs.ghostunnel}")
+    setup = "setting up landlock rules to limit process privileges"
+    service.succeed("journalctl --sync")
+    for unit in ["ghostunnel-server-plain-old", "ghostunnel-server-client-cert"]:
+      invocation = service.succeed(f"systemctl show --property InvocationID --value {unit}").strip()
+      journal = f"journalctl _SYSTEMD_INVOCATION_ID={invocation}"
+      service.succeed(f"{journal} --grep '{setup}'")
+      for failure in failures:
+        # journalctl exits with 1 when no entry matches, and also on errors.
+        # An error also fails the grep above, which reads the same journal.
+        service.succeed(f"rc=0; {journal} --grep '{failure}' || rc=$?; test $rc = 1")
+
+    def grep_journal(unit, needle):
+      return f"journalctl --unit {unit} --output cat | grep --fixed-strings '{needle}'"
+
+    missing_path_error = 'unable to set up landlock: populating ruleset for "/missing" with access {read_file,read_dir}: open: no such file or directory'
+
+    # "required" exits.
+    service.wait_until_succeeds(grep_journal("ghostunnel-server-required-missing-path", f"error: {missing_path_error}"))
+
+    # "best-effort" runs without the sandbox, which is why it listens.
+    service.succeed(grep_journal("ghostunnel-server-best-effort-missing-path", f"warning: {missing_path_error}"))
+
+    # "disabled" does not set up the sandbox. grep exits with 1 when no line
+    # matches. The servers above share the needle, so a typo fails there.
+    service.succeed(f"rc=0; {grep_journal('ghostunnel-server-disabled', setup)} || rc=$?; test $rc = 1")
+
     # Client must authenticate with certificate
     client.fail("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
   '';
diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index cfc2fbecff46..edb2472e26b0 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -103,11 +103,12 @@ buildGo127Module (finalAttrs: {
       Nixpkgs build adds a `--landlock-allow-read` flag, which lets the sandbox
       read files and list directories in a further path. On NixOS, many paths
       in /etc are symlinks into the Nix store, so run ghostunnel with
-      `--landlock-allow-read=/nix/store` there. When ghostunnel cannot set up
+      `--landlock-allow-read=''${builtins.storeDir}` there. When ghostunnel cannot set up
       the sandbox, for example because a `--landlock-allow-read` path is a file
       or does not exist, it logs a warning and runs without the sandbox. The
       Nixpkgs build adds a `--require-landlock` flag, which makes it exit
-      instead.
+      instead. The NixOS module and the modular service pass both flags by
+      default.
     '';
     homepage = "https://github.com/ghostunnel/ghostunnel#readme";
     changelog = "https://github.com/ghostunnel/ghostunnel/releases/tag/${finalAttrs.src.rev}";
diff --git a/pkgs/by-name/gh/ghostunnel/service.nix b/pkgs/by-name/gh/ghostunnel/service.nix
index 67e2ba60add4..eca2a0f5a309 100644
--- a/pkgs/by-name/gh/ghostunnel/service.nix
+++ b/pkgs/by-name/gh/ghostunnel/service.nix
@@ -20,6 +20,13 @@ let
     ;
   cfg = config.ghostunnel;
 
+  landlockArguments = rec {
+    # Many paths in /etc are symlinks into the store.
+    best-effort = [ "--landlock-allow-read=${builtins.storeDir}" ];
+    required = best-effort ++ [ "--require-landlock" ];
+    disabled = [ "--disable-landlock" ];
+  };
+
 in
 {
   # https://nixos.org/manual/nixos/unstable/#modular-services
@@ -149,6 +156,33 @@ in
         type = types.bool;
         default = false;
       };
+
+      landlock = mkOption {
+        description = ''
+          Whether ghostunnel runs in its landlock sandbox, which limits the
+          files and network ports that the process can use.
+
+          - `"required"`: ghostunnel exits if it cannot set up the sandbox.
+          - `"best-effort"`: if ghostunnel cannot set up the sandbox, it logs
+            a warning and runs without it. Ghostunnel does this by default.
+          - `"disabled"`: ghostunnel runs without the sandbox.
+
+          On a kernel with an older landlock version, the sandbox lacks some
+          restrictions. Ghostunnel then logs a warning and runs, also with
+          `"required"`. With PKCS#11, ghostunnel runs without the sandbox, so
+          `"required"` does not work with it.
+
+          The sandbox can read the Nix store, because many paths in `/etc`
+          are symlinks into it. To allow another directory, add
+          `--landlock-allow-read=DIR` to {option}`${options.ghostunnel.extraArguments}`.
+        '';
+        type = types.enum [
+          "required"
+          "best-effort"
+          "disabled"
+        ];
+        default = "required";
+      };
     };
   };
 
@@ -187,9 +221,9 @@ in
     process = {
       argv = [
         (getExe cfg.package)
-        # ghostunnel's landlock rules don't like reading the CA certs from /etc
-        # because they are links to /nix/store, which isn't part of its rules
-        "--disable-landlock"
+      ]
+      ++ landlockArguments.${cfg.landlock}
+      ++ [
         "server"
         "--listen"
         cfg.listen
