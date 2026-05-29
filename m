From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Fri, 29 May 2026 20:50:12 +0000
Message-ID: <525702.patch.b2a077778ebe@nixpkgs.nixlore.dev>
In-Reply-To: <525702@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702/commits/b2a077778ebe0b3df43eef885e798cdbad8c7a38
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fleet-desktop/package.nix     | 61 ++++++++++++++
 .../fl/fleet-orbit/0001-orbit-nixos.patch     | 81 +++++++++++++++++++
 .../0002-osqueryd-path-override.patch         | 40 +++++++++
 .../fleet-orbit/0003-osquery-log-path.patch   | 29 +++++++
 .../fl/fleet-orbit/0004-scripts-nixos.patch   | 33 ++++++++
 pkgs/by-name/fl/fleet-orbit/package.nix       | 70 ++++++++++++++++
 6 files changed, 314 insertions(+)
 create mode 100644 pkgs/by-name/fl/fleet-desktop/package.nix
 create mode 100644 pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch
 create mode 100644 pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch
 create mode 100644 pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch
 create mode 100644 pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch
 create mode 100644 pkgs/by-name/fl/fleet-orbit/package.nix

diff --git a/pkgs/by-name/fl/fleet-desktop/package.nix b/pkgs/by-name/fl/fleet-desktop/package.nix
new file mode 100644
index 000000000000..63e665ed0b52
--- /dev/null
+++ b/pkgs/by-name/fl/fleet-desktop/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildGoModule,
+  fleet-orbit,
+  gtk3,
+  libayatana-appindicator,
+  nixosTests,
+  pkg-config,
+  versionCheckHook,
+}:
+
+buildGoModule {
+  pname = "fleet-desktop";
+  inherit (fleet-orbit) version src;
+  __structuredAttrs = true;
+
+  vendorHash = "sha256-fhACxmzJY0PEQmMbjQxlfQh5ZJ+7a4um0s8xFQq+57w=";
+
+  env.CGO_ENABLED = "1";
+
+  subPackages = [ "orbit/cmd/desktop" ];
+
+  goFlags = [ "-buildvcs=false" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${fleet-orbit.version}"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    libayatana-appindicator
+  ];
+
+  postInstall = ''
+    mv "$out/bin/desktop" "$out/bin/fleet-desktop"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.tests = {
+    inherit (nixosTests) orbit;
+  };
+
+  meta = {
+    description = "Fleet's desktop tray application";
+    homepage = "https://github.com/fleetdm/fleet";
+    changelog = "https://github.com/fleetdm/fleet/releases/tag/orbit-v${fleet-orbit.version}";
+    license = lib.licenses.mit;
+    mainProgram = "fleet-desktop";
+    maintainers = with lib.maintainers; [ adrielvelazquez ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+}
diff --git a/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch b/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch
new file mode 100644
index 000000000000..64b62718ff63
--- /dev/null
+++ b/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch
@@ -0,0 +1,81 @@
+diff --git a/orbit/pkg/scripts/exec_nonwindows.go b/orbit/pkg/scripts/exec_nonwindows.go
+index cedbd73..b16d150 100644
+--- a/orbit/pkg/scripts/exec_nonwindows.go
++++ b/orbit/pkg/scripts/exec_nonwindows.go
+@@ -6,14 +6,49 @@ import (
+ 	"context"
+ 	"os"
+ 	"os/exec"
+ 	"path/filepath"
++	"strings"
+ 	"time"
+ 
+ 	"github.com/fleetdm/fleet/v4/server/contexts/ctxerr"
+ 	"github.com/fleetdm/fleet/v4/server/fleet"
+ )
+ 
++// patchShebang replaces common shebang paths with NixOS-style paths.
++func patchShebang(contents []byte) []byte {
++	script := string(contents)
++
++	if !strings.HasPrefix(script, "#!") {
++		return contents
++	}
++
++	firstLineEnd := strings.Index(script, "\n")
++	if firstLineEnd == -1 {
++		firstLineEnd = len(script)
++	}
++
++	shebang := script[:firstLineEnd]
++	rest := script[firstLineEnd:]
++
++	replacements := map[string]string{
++		"#!/bin/bash":        "#!/run/current-system/sw/bin/bash",
++		"#!/bin/sh":          "#!/run/current-system/sw/bin/sh",
++		"#!/bin/zsh":         "#!/run/current-system/sw/bin/zsh",
++		"#!/usr/bin/python":  "#!/run/current-system/sw/bin/python",
++		"#!/usr/bin/python3": "#!/run/current-system/sw/bin/python3",
++	}
++
++	for old, new := range replacements {
++		if strings.HasPrefix(shebang, old) {
++			shebang = new + strings.TrimPrefix(shebang, old)
++			break
++		}
++	}
++
++	return []byte(shebang + rest)
++}
++
+ func ExecCmd(ctx context.Context, scriptPath string, env []string) (output []byte, exitCode int, err error) {
+ 	// initialize to -1 in case the process never starts
+ 	exitCode = -1
+ 
+ 	contents, err := os.ReadFile(scriptPath)
+@@ -21,17 +56,25 @@ func ExecCmd(ctx context.Context, scriptPath string, env []string) (output []byt
+ 	if err != nil {
+ 		return nil, -1, ctxerr.Wrapf(ctx, err, "opening script for validation %s", scriptPath)
+ 	}
+-	directExecute, err := fleet.ValidateShebang(string(contents))
++	patchedContents := patchShebang(contents)
++	if string(patchedContents) != string(contents) {
++		err = os.WriteFile(scriptPath, patchedContents, 0o600)
++		if err != nil {
++			return nil, -1, ctxerr.Wrapf(ctx, err, "writing patched script %s", scriptPath)
++		}
++	}
++
++	directExecute, err := fleet.ValidateShebang(string(patchedContents))
+ 	if err != nil {
+ 		return nil, -1, ctxerr.Wrapf(ctx, err, "validating script %s", scriptPath)
+ 	}
+ 
+-	cmd := exec.CommandContext(ctx, "/bin/sh", scriptPath)
++	cmd := exec.CommandContext(ctx, "/run/current-system/sw/bin/sh", scriptPath)
+ 
+ 	if directExecute {
+ 		err = os.Chmod(scriptPath, 0o700) // nolint:gosec // G302
+ 		if err != nil {
+ 			return nil, -1, ctxerr.Wrapf(ctx, err, "marking script as executable %s", scriptPath)
+ 		}
diff --git a/pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch b/pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch
new file mode 100644
index 000000000000..411e96f21302
--- /dev/null
+++ b/pkgs/by-name/fl/fleet-orbit/0002-osqueryd-path-override.patch
@@ -0,0 +1,40 @@
+diff --git a/orbit/cmd/orbit/orbit.go b/orbit/cmd/orbit/orbit.go
+index ed6f10d..c4518fd 100644
+--- a/orbit/cmd/orbit/orbit.go
++++ b/orbit/cmd/orbit/orbit.go
+@@ -112,6 +112,16 @@ func main() {
+ 			Usage:   "Path to the Fleet server certificate chain",
+ 			EnvVars: []string{"ORBIT_FLEET_CERTIFICATE"},
+ 		},
++		&cli.StringFlag{
++			Name:    "osqueryd-path",
++			Usage:   "Override the path to the osqueryd binary",
++			EnvVars: []string{"NIX_ORBIT_OSQUERYD_PATH"},
++		},
++		&cli.StringFlag{
++			Name:    "desktop-path",
++			Usage:   "Override the path to the Fleet Desktop binary",
++			EnvVars: []string{"NIX_ORBIT_DESKTOP_PATH"},
++		},
+ 		&cli.StringFlag{
+ 			Name:    "fleet-desktop-alternative-browser-host",
+ 			Usage:   "Alternative host:port to use for Fleet Desktop in the browser (this may be required when using TLS client authentication in the Fleet server)",
+@@ -623,7 +633,17 @@ func orbitAction(c *cli.Context) error {
+ 	var updater *update.Updater
+ 	var updateRunner *update.Runner
+ 	var osqueryVersion string
+-	if !c.Bool("disable-updates") || c.Bool("dev-mode") {
++	if override := c.String("osqueryd-path"); override != "" {
++		log.Info().Msgf("Overriding osqueryd path: %s", override)
++		osquerydPath = override
++	}
++	if override := c.String("desktop-path"); override != "" {
++		log.Info().Msgf("Overriding Fleet Desktop path: %s", override)
++		desktopPath = override
++	}
++	if osquerydPath != "" && (!c.Bool("fleet-desktop") || desktopPath != "") {
++		log.Info().Msg("Using externally supplied component paths")
++	} else if !c.Bool("disable-updates") || c.Bool("dev-mode") {
+ 		updater, err := update.NewUpdater(opt)
+ 		if err != nil {
+ 			return fmt.Errorf("create updater: %w", err)
diff --git a/pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch b/pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch
new file mode 100644
index 000000000000..a57f3d7f017d
--- /dev/null
+++ b/pkgs/by-name/fl/fleet-orbit/0003-osquery-log-path.patch
@@ -0,0 +1,29 @@
+diff --git a/orbit/cmd/orbit/orbit.go b/orbit/cmd/orbit/orbit.go
+index ed6f10d..54af34b 100644
+--- a/orbit/cmd/orbit/orbit.go
++++ b/orbit/cmd/orbit/orbit.go
+@@ -242,6 +242,11 @@ func main() {
+ 			Usage:   "Sets a custom osquery database directory, it must be an absolute path",
+ 			EnvVars: []string{"ORBIT_OSQUERY_DB"},
+ 		},
++		&cli.StringFlag{
++			Name:    "osquery-log-path",
++			Usage:   "Path to osquery log file",
++			EnvVars: []string{"NIX_ORBIT_OSQUERY_LOG_PATH"},
++		},
+ 		&cli.BoolFlag{
+ 			Name:    "fleet-managed-host-identity-certificate",
+ 			Usage:   "Configures fleetd to use TPM-backed key to sign HTTP requests. This functionality is licensed under the Fleet EE License. Usage requires a current Fleet EE subscription.",
+@@ -862,7 +867,11 @@ func orbitAction(c *cli.Context) error {
+ 		optionsAfterFlagfile []osquery.Option
+ 	)
+ 	options = append(options, osquery.WithDataPath(c.String("root-dir"), ""))
+-	options = append(options, osquery.WithLogPath(filepath.Join(c.String("root-dir"), "osquery_log")))
++	osqueryLogPath := c.String("osquery-log-path")
++	if osqueryLogPath == "" {
++		osqueryLogPath = filepath.Join(c.String("root-dir"), "osquery_log")
++	}
++	options = append(options, osquery.WithLogPath(osqueryLogPath))
+ 	optionsAfterFlagfile = append(optionsAfterFlagfile, osquery.WithFlags(
+ 		[]string{"--database_path", osqueryDB},
+ 	))
diff --git a/pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch b/pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch
new file mode 100644
index 000000000000..fbcff826ca1d
--- /dev/null
+++ b/pkgs/by-name/fl/fleet-orbit/0004-scripts-nixos.patch
@@ -0,0 +1,33 @@
+diff --git a/server/fleet/scripts.go b/server/fleet/scripts.go
+index 4ae230e..930a520 100644
+--- a/server/fleet/scripts.go
++++ b/server/fleet/scripts.go
+@@ -387,8 +387,8 @@ const (
+ // anchored, so that it matches to the end of the line
+ var (
+ 	scriptHashbangValidation       = regexp.MustCompile(`^#!\s*(:?/usr)?/bin/(ba|z)?sh(?:\s*|\s+.*)$`)
+-	ErrUnsupportedInterpreter      = errors.New(`Interpreter not supported. Supported interpreters are "#!/bin/sh", "#!/bin/bash", "#!/bin/zsh", "#!/usr/bin/env python3", or an absolute path to "python" / "python3".`)
+-	ErrUnsupportedShellInterpreter = errors.New(`Interpreter not supported. Shell scripts must run in "#!/bin/sh", "#!/bin/bash", or "#!/bin/zsh."`)
++	ErrUnsupportedInterpreter      = errors.New(`Interpreter not supported. Supported interpreters are "#!/bin/sh", "#!/bin/bash", "#!/bin/zsh", "#!/run/current-system/sw/bin/sh", "#!/run/current-system/sw/bin/bash", "#!/run/current-system/sw/bin/zsh", "#!/usr/bin/env sh", "#!/usr/bin/env bash", "#!/usr/bin/env zsh", "#!/usr/bin/env python3", or an absolute path to "python" / "python3".`)
++	ErrUnsupportedShellInterpreter = errors.New(`Interpreter not supported. Shell scripts must run in "#!/bin/sh", "#!/bin/bash", "#!/bin/zsh", "#!/run/current-system/sw/bin/sh", "#!/run/current-system/sw/bin/bash", "#!/run/current-system/sw/bin/zsh", or their "/usr/bin/env" equivalents.`)
+ )
+ 
+ type ShebangKind int
+@@ -454,7 +454,7 @@ func shebangInfo(contents string) (kind shebangKind, directExecute bool, err err
+ 	// Support env-based shebangs like "#!/usr/bin/env python3"
+ 	if base == "env" {
+ 		// Require env to be in /bin or /usr/bin (common, predictable locations)
+-		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") {
++		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") && !strings.HasPrefix(interp, "/run/current-system/sw/bin/") {
+ 			return shebangNone, false, ErrUnsupportedInterpreter
+ 		}
+ 
+@@ -486,7 +486,7 @@ func shebangInfo(contents string) (kind shebangKind, directExecute bool, err err
+ 
+ 	switch {
+ 	case base == "sh" || base == "bash" || base == "zsh":
+-		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") {
++		if !strings.HasPrefix(interp, "/bin/") && !strings.HasPrefix(interp, "/usr/bin/") && !strings.HasPrefix(interp, "/run/current-system/sw/bin/") {
+ 			return shebangNone, false, ErrUnsupportedInterpreter
+ 		}
+ 		return shebangShell, true, nil
diff --git a/pkgs/by-name/fl/fleet-orbit/package.nix b/pkgs/by-name/fl/fleet-orbit/package.nix
new file mode 100644
index 000000000000..0404c214a29a
--- /dev/null
+++ b/pkgs/by-name/fl/fleet-orbit/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "fleet-orbit";
+  version = "1.55.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fleetdm";
+    repo = "fleet";
+    tag = "orbit-v${finalAttrs.version}";
+    hash = "sha256-gaS6A9Zfpb/VMQMAO5qI0lIaohD8jj4KWFRTU0OeqMo=";
+  };
+
+  vendorHash = "sha256-fhACxmzJY0PEQmMbjQxlfQh5ZJ+7a4um0s8xFQq+57w=";
+
+  env.CGO_ENABLED = "1";
+
+  subPackages = [ "orbit/cmd/orbit" ];
+
+  goFlags = [ "-buildvcs=false" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Version=${finalAttrs.version}"
+    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Commit=0000000000000000000000000000000000000000"
+    "-X=github.com/fleetdm/fleet/v4/orbit/pkg/build.Date=1970-01-01T00:00:00Z"
+  ];
+
+  patches = [
+    ./0001-orbit-nixos.patch
+    ./0002-osqueryd-path-override.patch
+    ./0003-osquery-log-path.patch
+    ./0004-scripts-nixos.patch
+  ];
+
+  doInstallCheck = true;
+  versionCheckProgramArg = "version";
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.tests = {
+    inherit (nixosTests) orbit;
+  };
+
+  meta = {
+    description = "Fleet's lightweight osquery manager";
+    homepage = "https://github.com/fleetdm/fleet";
+    changelog = "https://github.com/fleetdm/fleet/releases/tag/orbit-v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      {
+        shortName = "fleet-ee";
+        fullName = "Fleet Enterprise Edition License";
+        url = "https://github.com/fleetdm/fleet/blob/orbit-v${finalAttrs.version}/ee/LICENSE";
+        free = false;
+      }
+    ];
+    mainProgram = "orbit";
+    maintainers = with lib.maintainers; [ adrielvelazquez ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
