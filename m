From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fleet-{orbit,desktop}: 1.55.0 -> 1.63.0
Date: Thu, 27 Aug 2026 00:18:56 +0000
Message-ID: <556865.patch.3083fd136ac5@nixpkgs.nixlore.dev>
In-Reply-To: <556865@nixpkgs.nixlore.dev>
References: <556865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556865/commits/3083fd136ac51532cd07aac0dc5543f4d3d1436a
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/orbit.nix   | 32 +++++++-
 nixos/tests/orbit.nix                         | 19 ++++-
 pkgs/by-name/fl/fleet-desktop/package.nix     | 15 ++--
 .../fl/fleet-orbit/0001-orbit-nixos.patch     | 81 -------------------
 .../0002-osqueryd-path-override.patch         | 40 ---------
 .../fleet-orbit/0003-osquery-log-path.patch   | 29 -------
 .../fl/fleet-orbit/0004-scripts-nixos.patch   | 33 --------
 pkgs/by-name/fl/fleet-orbit/package.nix       | 37 +++++----
 8 files changed, 74 insertions(+), 212 deletions(-)
 delete mode 100644 pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch
 delete mode 100644 pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch
 delete mode 100644 pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch
 delete mode 100644 pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch

diff --git a/nixos/modules/services/monitoring/orbit.nix b/nixos/modules/services/monitoring/orbit.nix
index bbaa7f3a0627..49c11086a062 100644
--- a/nixos/modules/services/monitoring/orbit.nix
+++ b/nixos/modules/services/monitoring/orbit.nix
@@ -43,6 +43,20 @@ in
 
     osqueryPackage = lib.mkPackageOption pkgs "osquery" { };
 
+    scriptPackages = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [
+        pkgs.bash
+        pkgs.zsh
+        pkgs.python3
+      ];
+      defaultText = lib.literalExpression "[ pkgs.bash pkgs.zsh pkgs.python3 ]";
+      description = ''
+        Packages added to the Orbit service PATH when Fleet script execution is enabled.
+        These are used by scripts with env-based shebangs.
+      '';
+    };
+
     desktop = {
       enable = lib.mkEnableOption "Fleet Desktop tray application";
 
@@ -59,6 +73,12 @@ in
       };
     };
 
+    setupExperience = {
+      enable = lib.mkEnableOption "Fleet's web setup experience" // {
+        default = true;
+      };
+    };
+
     fleetUrl = lib.mkOption {
       type = lib.types.str;
       example = "https://fleet.example.com";
@@ -154,6 +174,7 @@ in
         ORBIT_HOST_IDENTIFIER = cfg.hostIdentifier;
         ORBIT_INSECURE = lib.boolToString cfg.insecure;
         ORBIT_FLEET_DESKTOP_ALTERNATIVE_BROWSER_HOST = cfg.desktop.alternativeBrowserHost;
+        ORBIT_DISABLE_SETUP_EXPERIENCE = lib.boolToString (!cfg.setupExperience.enable);
 
         ORBIT_DISABLE_KEYSTORE = "true";
         ORBIT_DISABLE_UPDATES = "true";
@@ -161,11 +182,16 @@ in
         ORBIT_LOG_FILE = "/var/log/orbit/orbit.log";
         ORBIT_OSQUERY_DB = "/var/lib/orbit/osquery.db";
         ORBIT_ROOT_DIR = "/var/lib/orbit";
-        NIX_ORBIT_OSQUERYD_PATH = lib.getExe' cfg.osqueryPackage "osqueryd";
-        NIX_ORBIT_OSQUERY_LOG_PATH = "/var/log/orbit/osquery";
-        NIX_ORBIT_DESKTOP_PATH = if cfg.desktop.enable then lib.getExe cfg.desktop.package else null;
+        ORBIT_OSQUERYD_PATH = lib.getExe' cfg.osqueryPackage "osqueryd";
+        ORBIT_OSQUERY_LOG_PATH = "/var/log/orbit/osquery";
+        ORBIT_DESKTOP_PATH = if cfg.desktop.enable then lib.getExe cfg.desktop.package else null;
       };
 
+      path = [
+        (lib.dirOf config.security.wrapperDir)
+      ]
+      ++ lib.optionals cfg.enableScripts cfg.scriptPackages;
+
       serviceConfig = {
         ExecStart = lib.getExe cfg.orbitPackage;
         LoadCredential = [ "enroll-secret:${cfg.enrollSecretPath}" ];
diff --git a/nixos/tests/orbit.nix b/nixos/tests/orbit.nix
index 2c9b1cfbc7a1..85f06499955a 100644
--- a/nixos/tests/orbit.nix
+++ b/nixos/tests/orbit.nix
@@ -16,7 +16,15 @@
             test "$ORBIT_FLEET_URL" = "https://fleet.example.test"
             test -r "$ORBIT_ENROLL_SECRET_PATH"
             test "$(cat "$ORBIT_ENROLL_SECRET_PATH")" = "test-secret"
-            test -x "$NIX_ORBIT_OSQUERYD_PATH"
+            test -x "$ORBIT_OSQUERYD_PATH"
+            test -x "$ORBIT_DESKTOP_PATH"
+            test -z "''${ORBIT_BROWSER_PATH-}"
+            test "$ORBIT_OSQUERY_LOG_PATH" = "/var/log/orbit/osquery"
+            test "$ORBIT_DISABLE_SETUP_EXPERIENCE" = "true"
+            command -v bash
+            command -v zsh
+            command -v python3
+            test "$(command -v sudo)" = "/run/wrappers/bin/sudo"
             sleep infinity
           '';
         };
@@ -32,10 +40,16 @@
           };
           alternativeBrowserHost = "fleet-browser.example.test";
         };
+        setupExperience.enable = false;
         fleetUrl = "https://fleet.example.test";
         enrollSecretPath = "/etc/fleet/enroll-secret";
         debug = true;
         enableScripts = true;
+        scriptPackages = [
+          pkgs.bash
+          pkgs.zsh
+          pkgs.python3
+        ];
         hostIdentifier = "uuid";
       };
     };
@@ -43,5 +57,8 @@
   testScript = ''
     machine.start()
     machine.wait_for_unit("orbit.service")
+    machine.succeed("systemctl is-active orbit.service")
+    machine.succeed("test -d /var/lib/orbit")
+    machine.succeed("test -d /var/log/orbit")
   '';
 }
diff --git a/pkgs/by-name/fl/fleet-desktop/package.nix b/pkgs/by-name/fl/fleet-desktop/package.nix
index 162dc3617700..b2db163e3987 100644
--- a/pkgs/by-name/fl/fleet-desktop/package.nix
+++ b/pkgs/by-name/fl/fleet-desktop/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fleet-orbit,
   gtk3,
   libayatana-appindicator,
@@ -9,13 +9,11 @@
   versionCheckHook,
 }:
 
-buildGoModule {
+buildGo127Module {
   pname = "fleet-desktop";
-  inherit (fleet-orbit) version src;
+  inherit (fleet-orbit) version src vendorHash;
   __structuredAttrs = true;
 
-  vendorHash = "sha256-fhACxmzJY0PEQmMbjQxlfQh5ZJ+7a4um0s8xFQq+57w=";
-
   env.CGO_ENABLED = "1";
 
   subPackages = [ "orbit/cmd/desktop" ];
@@ -28,9 +26,7 @@ buildGoModule {
     "-X=main.version=${fleet-orbit.version}"
   ];
 
-  nativeBuildInputs = [
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     gtk3
@@ -43,6 +39,9 @@ buildGoModule {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  postInstallCheck = ''
+    test ! -e "$out/bin/.fleet-desktop-wrapped"
+  '';
 
   passthru.tests = {
     inherit (nixosTests) orbit;
diff --git a/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch b/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch
deleted file mode 100644
index 64b62718ff63..000000000000
--- a/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-diff --git a/orbit/pkg/scripts/exec_nonwindows.go b/orbit/pkg/scripts/exec_nonwindows.go
-index cedbd73..b16d150 100644
---- a/orbit/pkg/scripts/exec_nonwindows.go
-+++ b/orbit/pkg/scripts/exec_nonwindows.go
-@@ -6,14 +6,49 @@ import (
- 	"context"
- 	"os"
- 	"os/exec"
- 	"path/filepath"
-+	"strings"
- 	"time"
- 
- 	"github.com/fleetdm/fleet/v4/server/contexts/ctxerr"
- 	"github.com/fleetdm/fleet/v4/server/fleet"
- )
- 
-+// patchShebang replaces common shebang paths with NixOS-style paths.
-+func patchShebang(contents []byte) []byte {
-+	script := string(contents)
-+
-+	if !strings.HasPrefix(script, "#!") {
-+		return contents
-+	}
-+
-+	firstLineEnd := strings.Index(script, "\n")
-+	if firstLineEnd == -1 {
-+		firstLineEnd = len(script)
-+	}
-+
-+	shebang := script[:firstLineEnd]
-+	rest := script[firstLineEnd:]
-+
-+	replacements := map[string]string{
-+		"#!/bin/bash":        "#!/run/current-system/sw/bin/bash",
-+		"#!/bin/sh":          "#!/run/current-system/sw/bin/sh",
-+		"#!/bin/zsh":         "#!/run/current-system/sw/bin/zsh",
-+		"#!/usr/bin/python":  "#!/run/current-system/sw/bin/python",
-+		"#!/usr/bin/python3": "#!/run/current-system/sw/bin/python3",
-+	}
-+
-+	for old, new := range replacements {
-+		if strings.HasPrefix(shebang, old) {
-+			shebang = new + strings.TrimPrefix(shebang, old)
-+			break
-+		}
-+	}
-+
-+	return []byte(shebang + rest)
-+}
-+
- func ExecCmd(ctx context.Context, scriptPath string, env []string) (output []byte, exitCode int, err error) {
- 	// initialize to -1 in case the process never starts
- 	exitCode = -1
- 
- 	contents, err := os.ReadFile(scriptPath)
-@@ -21,17 +56,25 @@ func ExecCmd(ctx context.Context, scriptPath string, env []string) (output []byt
- 	if err != nil {
- 		return nil, -1, ctxerr.Wrapf(ctx, err, "opening script for validation %s", scriptPath)
- 	}
--	directExecute, err := fleet.ValidateShebang(string(contents))
-+	patchedContents := patchShebang(contents)
-+	if string(patchedContents) != string(contents) {
-+		err = os.WriteFile(scriptPath, patchedContents, 0o600)
-+		if err != nil {
-+			return nil, -1, ctxerr.Wrapf(ctx, err, "writing patched script %s", scriptPath)
-+		}
-+	}
-+
-+	directExecute, err := fleet.ValidateShebang(string(patchedContents))
- 	if err != nil {
- 		return nil, -1, ctxerr.Wrapf(ctx, err, "validating script %s", scriptPath)
- 	}
- 
--	cmd := exec.CommandContext(ctx, "/bin/sh", scriptPath)
-+	cmd := exec.CommandContext(ctx, "/run/current-system/sw/bin/sh", scriptPath)
- 
- 	if directExecute {
- 		err = os.Chmod(scriptPath, 0o700) // nolint:gosec // G302
- 		if err != nil {
- 			return nil, -1, ctxerr.Wrapf(ctx, err, "marking script as executable %s", scriptPath)
- 		}
diff --git a/pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch b/pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch
deleted file mode 100644
index 411e96f21302..000000000000
--- a/pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/orbit/cmd/orbit/orbit.go b/orbit/cmd/orbit/orbit.go
-index ed6f10d..c4518fd 100644
---- a/orbit/cmd/orbit/orbit.go
-+++ b/orbit/cmd/orbit/orbit.go
-@@ -112,6 +112,16 @@ func main() {
- 			Usage:   "Path to the Fleet server certificate chain",
- 			EnvVars: []string{"ORBIT_FLEET_CERTIFICATE"},
- 		},
-+		&cli.StringFlag{
-+			Name:    "osqueryd-path",
-+			Usage:   "Override the path to the osqueryd binary",
-+			EnvVars: []string{"NIX_ORBIT_OSQUERYD_PATH"},
-+		},
-+		&cli.StringFlag{
-+			Name:    "desktop-path",
-+			Usage:   "Override the path to the Fleet Desktop binary",
-+			EnvVars: []string{"NIX_ORBIT_DESKTOP_PATH"},
-+		},
- 		&cli.StringFlag{
- 			Name:    "fleet-desktop-alternative-browser-host",
- 			Usage:   "Alternative host:port to use for Fleet Desktop in the browser (this may be required when using TLS client authentication in the Fleet server)",
-@@ -623,7 +633,17 @@ func orbitAction(c *cli.Context) error {
- 	var updater *update.Updater
- 	var updateRunner *update.Runner
- 	var osqueryVersion string
--	if !c.Bool("disable-updates") || c.Bool("dev-mode") {
-+	if override := c.String("osqueryd-path"); override != "" {
-+		log.Info().Msgf("Overriding osqueryd path: %s", override)
-+		osquerydPath = override
-+	}
-+	if override := c.String("desktop-path"); override != "" {
-+		log.Info().Msgf("Overriding Fleet Desktop path: %s", override)
-+		desktopPath = override
-+	}
-+	if osquerydPath != "" && (!c.Bool("fleet-desktop") || desktopPath != "") {
-+		log.Info().Msg("Using externally supplied component paths")
-+	} else if !c.Bool("disable-updates") || c.Bool("dev-mode") {
- 		updater, err := update.NewUpdater(opt)
- 		if err != nil {
- 			return fmt.Errorf("create updater: %w", err)
diff --git a/pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch b/pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch
deleted file mode 100644
index a57f3d7f017d..000000000000
--- a/pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-diff --git a/orbit/cmd/orbit/orbit.go b/orbit/cmd/orbit/orbit.go
-index ed6f10d..54af34b 100644
---- a/orbit/cmd/orbit/orbit.go
-+++ b/orbit/cmd/orbit/orbit.go
-@@ -242,6 +242,11 @@ func main() {
- 			Usage:   "Sets a custom osquery database directory, it must be an absolute path",
- 			EnvVars: []string{"ORBIT_OSQUERY_DB"},
- 		},
-+		&cli.StringFlag{
-+			Name:    "osquery-log-path",
-+			Usage:   "Path to osquery log file",
-+			EnvVars: []string{"NIX_ORBIT_OSQUERY_LOG_PATH"},
-+		},
- 		&cli.BoolFlag{
- 			Name:    "fleet-managed-host-identity-certificate",
- 			Usage:   "Configures fleetd to use TPM-backed key to sign HTTP requests. This functionality is licensed under the Fleet EE License. Usage requires a current Fleet EE subscription.",
-@@ -862,7 +867,11 @@ func orbitAction(c *cli.Context) error {
- 		optionsAfterFlagfile []osquery.Option
- 	)
- 	options = append(options, osquery.WithDataPath(c.String("root-dir"), ""))
--	options = append(options, osquery.WithLogPath(filepath.Join(c.String("root-dir"), "osquery_log")))
-+	osqueryLogPath := c.String("osquery-log-path")
-+	if osqueryLogPath == "" {
-+		osqueryLogPath = filepath.Join(c.String("root-dir"), "osquery_log")
-+	}
-+	options = append(options, osquery.WithLogPath(osqueryLogPath))
- 	optionsAfterFlagfile = append(optionsAfterFlagfile, osquery.WithFlags(
- 		[]string{"--database_path", osqueryDB},
- 	))
diff --git a/pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch b/pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch
deleted file mode 100644
index fbcff826ca1d..000000000000
--- a/pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-diff --git a/server/fleet/scripts.go b/server/fleet/scripts.go
-index 4ae230e..930a520 100644
---- a/server/fleet/scripts.go
-+++ b/server/fleet/scripts.go
-@@ -387,8 +387,8 @@ const (
- // anchored, so that it matches to the end of the line
- var (
- 	scriptHashbangValidation       = regexp.MustCompile(`^#!\s*(:?/usr)?/bin/(ba|z)?sh(?:\s*|\s+.*)$`)
--	ErrUnsupportedInterpreter      = errors.New(`Interpreter not supported. Supported interpreters are "#!/bin/sh", "#!/bin/bash", "#!/bin/zsh", "#!/usr/bin/env python3", or an absolute path to "python" / "python3".`)
--	ErrUnsupportedShellInterpreter = errors.New(`Interpreter not supported. Shell scripts must run in "#!/bin/sh", "#!/bin/bash", or "#!/bin/zsh."`)
-+	ErrUnsupportedInterpreter      = errors.New(`Interpreter not supported. Supported interpreters are "#!/bin/sh", "#!/bin/bash", "#!/bin/zsh", "#!/run/current-system/sw/bin/sh", "#!/run/current-system/sw/bin/bash", "#!/run/current-system/sw/bin/zsh", "#!/usr/bin/env sh", "#!/usr/bin/env bash", "#!/usr/bin/env zsh", "#!/usr/bin/env python3", or an absolute path to "python" / "python3".`)
-+	ErrUnsupportedShellInterpreter = errors.New(`Interpreter not supported. Shell scripts must run in "#!/bin/sh", "#!/bin/bash", "#!/bin/zsh", "#!/run/current-system/sw/bin/sh", "#!/run/current-system/sw/bin/bash", "#!/run/current-system/sw/bin/zsh", or their "/usr/bin/env" equivalents.`)
- )
- 
- type ShebangKind int
-@@ -454,7 +454,7 @@ func shebangInfo(contents string) (kind shebangKind, directExecute bool, err err
- 	// Support env-based shebangs like "#!/usr/bin/env python3"
- 	if base == "env" {
- 		// Require env to be in /bin or /usr/bin (common, predictable locations)
--		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") {
-+		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") && !strings.HasPrefix(interp, "/run/current-system/sw/bin/") {
- 			return shebangNone, false, ErrUnsupportedInterpreter
- 		}
- 
-@@ -486,7 +486,7 @@ func shebangInfo(contents string) (kind shebangKind, directExecute bool, err err
- 
- 	switch {
- 	case base == "sh" || base == "bash" || base == "zsh":
--		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") {
-+		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") && !strings.HasPrefix(interp, "/run/current-system/sw/bin/") {
- 			return shebangNone, false, ErrUnsupportedInterpreter
- 		}
- 		return shebangShell, true, nil
diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
index a655ea0a218c..f33e8a231c92 100644
--- a/pkgs/by-name/fl/fleet-orbit/package.nix
+++ b/pkgs/by-name/fl/fleet-orbit/package.nix
@@ -1,24 +1,25 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
+  nix-update-script,
   nixosTests,
   versionCheckHook,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "fleet-orbit";
-  version = "1.55.0";
+  version = "1.63.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fleetdm";
     repo = "fleet";
-    tag = "orbit-v${finalAttrs.version}";
-    hash = "sha256-gaS6A9Zfpb/VMQMAO5qI0lIaohD8jj4KWFRTU0OeqMo=";
+    rev = "5e2f9163460ac8246bbace9192bcb99e8a2989e3";
+    hash = "sha256-cKF1nE9kK22EfB0Ky+vp8QaBDYcZ00mwWNU9BJwWAx8=";
   };
 
-  vendorHash = "sha256-fhACxmzJY0PEQmMbjQxlfQh5ZJ+7a4um0s8xFQq+57w=";
+  vendorHash = "sha256-mnjllTf4m8Kirx0TKKWzr0haA/zwiZMWYEYRifVeFpQ=";
 
   env.CGO_ENABLED = "1";
 
@@ -30,23 +31,25 @@ buildGoModule (finalAttrs: {
     "-s"
     "-w"
     "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Version=${finalAttrs.version}"
-    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Commit=0000000000000000000000000000000000000000"
+    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Commit=${finalAttrs.src.rev}"
     "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Date=1970-01-01T00:00:00Z"
   ];
 
-  patches = [
-    ./0001-orbit-nixos.patch
-    ./0002-osqueryd-path-override.patch
-    ./0003-osquery-log-path.patch
-    ./0004-scripts-nixos.patch
-  ];
-
   doInstallCheck = true;
   versionCheckProgramArg = "version";
   nativeInstallCheckInputs = [ versionCheckHook ];
+  postInstallCheck = ''
+    "$out/bin/orbit" version | grep -Fqx "commit - ${finalAttrs.src.rev}"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version-regex=^orbit-v([0-9.]+)$" ];
+    };
 
-  passthru.tests = {
-    inherit (nixosTests) orbit;
+    tests = {
+      inherit (nixosTests) orbit;
+    };
   };
 
   meta = {
@@ -58,7 +61,7 @@ buildGoModule (finalAttrs: {
       (lib.licenses.mkLicense {
         shortName = "fleet-ee";
         fullName = "Fleet Enterprise Edition License";
-        url = "https://github.com/fleetdm/fleet/blob/orbit-v${finalAttrs.version}/ee/LICENSE";
+        url = "https://github.com/fleetdm/fleet/blob/${finalAttrs.src.rev}/ee/LICENSE";
         free = false;
       })
     ];
