From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: run in an FHS env on Linux
Date: Thu, 12 Nov 2026 20:05:14 +0000
Message-ID: <587352.patch.6e6f969d403e@nixpkgs.nixlore.dev>
In-Reply-To: <587352@nixpkgs.nixlore.dev>
References: <587352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587352/commits/6e6f969d403e39ad3d6e133041adc2da7e0f07be
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ESPHome builds ESP32 firmware with ESP-IDF by default since 2026.7
and ESP8266 firmware with its own Arduino toolchain since 2026.10,
rather than through PlatformIO, whose buildFHSEnv wrapper used to run
the prebuilt compilers. Both download gcc, cmake and other tools built
for generic Linux, whose interpreter is /lib64/ld-linux-x86-64.so.2,
so every compile fails with stub-ld's "Could not start dynamically
linked executable".

On Linux, wrap the esphome CLI in buildFHSEnv, as arduino-cli does
for the same problem, and keep the Python application as
passthru.unwrapped. Besides the FHS base packages, the env carries
zlib and zstd for the toolchains and ncurses, libusb1 and udev for the
ESP-IDF debugging and flashing tools. Darwin is unchanged.

esphome-device-builder imports esphome as a Python module, so it now
takes that from esphome.unwrapped, and runs the FHS CLI for compiles.
Its dependency list named the esphome function argument, which `with`
does not shadow, so it now names pythonPackages.esphome explicitly.

nixosTests.esphome runs `esphome version`, and a zlib-linked ELF with
a generic interpreter path and no RPATH in an FHS env with the same
targetPkgs, from a oneshot that copies the esphome unit's
serviceConfig, so under its seccomp filter, MemoryDenyWriteExecute and
empty capability set. It also checks that sh resolves on the FHS PATH,
and that the ELF does not run outside the env.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/esphome.nix                       | 62 ++++++++++++++++++-
 .../es/esphome-device-builder/package.nix     |  6 +-
 pkgs/by-name/es/esphome/package.nix           | 39 +++++++++++-
 3 files changed, 102 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/esphome.nix b/nixos/tests/esphome.nix
index e3ff4140fa51..8982e829cbe1 100644
--- a/nixos/tests/esphome.nix
+++ b/nixos/tests/esphome.nix
@@ -4,6 +4,39 @@ let
   testPort = 6052;
   remoteBuildPort = 6055;
   unixSocket = "/run/esphome/esphome.sock";
+
+  # Stands in for the toolchains ESPHome downloads: built for generic Linux,
+  # with the FHS loader path and no RPATH.
+  genericElf =
+    pkgs.runCommandCC "generic-linux-elf"
+      {
+        nativeBuildInputs = [ pkgs.patchelf ];
+        buildInputs = [ pkgs.zlib ];
+      }
+      ''
+        mkdir -p $out/bin
+        cat > hello.c <<'C'
+        #include <stdio.h>
+        #include <zlib.h>
+        int main(void) { printf("generic-linux-ok zlib %s\n", zlibVersion()); return 0; }
+        C
+        $CC hello.c -lz -o $out/bin/generic-hello
+        patchelf $out/bin/generic-hello \
+          --set-interpreter /${pkgs.stdenv.hostPlatform.libDir}/${baseNameOf pkgs.stdenv.cc.bintools.dynamicLinker} \
+          --remove-rpath
+      '';
+
+  # The FHS env esphome runs in, with a probe in place of the esphome CLI.
+  esphomeFHSProbe = pkgs.buildFHSEnv {
+    name = "esphome-fhs-probe";
+    inherit (pkgs.esphome.args) targetPkgs;
+    runScript = pkgs.writeShellScript "esphome-fhs-probe" ''
+      set -eu
+      # ESP-IDF builds run ninja, which in nixpkgs spawns `sh` from PATH.
+      command -v sh
+      exec ${genericElf}/bin/generic-hello
+    '';
+  };
 in
 {
   name = "esphome";
@@ -14,7 +47,7 @@ in
 
   nodes = {
     esphomeTcp =
-      { ... }:
+      { config, ... }:
       {
         services.esphome = {
           enable = true;
@@ -22,6 +55,22 @@ in
           address = "0.0.0.0";
           openFirewall = true;
         };
+
+        # Runs the esphome CLI and the probe with the esphome unit's mounts,
+        # environment and hardening (seccomp filter, MemoryDenyWriteExecute,
+        # no capabilities).
+        systemd.services.esphome-probe = {
+          inherit (config.systemd.services.esphome) path;
+          environment = removeAttrs config.systemd.services.esphome.environment [ "PATH" ];
+          serviceConfig = config.systemd.services.esphome.serviceConfig // {
+            Type = "oneshot";
+            ExecStart = [
+              "${lib.getExe pkgs.esphome} version"
+              (lib.getExe esphomeFHSProbe)
+            ];
+            Restart = "no";
+          };
+        };
       };
 
     esphomeUnix =
@@ -50,6 +99,17 @@ in
     esphomeTcp.wait_for_open_port(${toString testPort})
     esphomeTcp.succeed("curl --fail http://localhost:${toString testPort}/")
 
+    with subtest("the esphome FHS env runs a generic Linux ELF with the esphome unit's hardening"):
+        esphomeTcp.succeed("systemctl start esphome-probe.service")
+        output = esphomeTcp.succeed("journalctl -o cat -u esphome-probe.service")
+        assert "Version: ${pkgs.esphome.version}" in output, output
+        assert "/usr/bin/sh" in output, output
+        assert "generic-linux-ok zlib" in output, output
+
+    with subtest("the generic Linux ELF does not run outside the FHS env"):
+        output = esphomeTcp.fail("${genericElf}/bin/generic-hello 2>&1")
+        assert "NixOS cannot run dynamically linked executables" in output, output
+
     esphomeUnix.wait_for_unit("esphome.service")
     esphomeUnix.wait_for_file("${unixSocket}")
     esphomeUnix.succeed("curl --fail --unix-socket ${unixSocket} http://localhost/")
diff --git a/pkgs/by-name/es/esphome-device-builder/package.nix b/pkgs/by-name/es/esphome-device-builder/package.nix
index 8ba83ffcda64..057efda64840 100644
--- a/pkgs/by-name/es/esphome-device-builder/package.nix
+++ b/pkgs/by-name/es/esphome-device-builder/package.nix
@@ -25,7 +25,7 @@ let
 
   pythonPackages = python3Packages.overrideScope (
     self: super: {
-      esphome = self.toPythonModule esphome;
+      esphome = self.toPythonModule (esphome.unwrapped or esphome);
       esphome-device-builder-frontend = self.callPackage ./frontend.nix {
         inherit meta;
       };
@@ -53,7 +53,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   dependencies = with pythonPackages; [
-    esphome
+    pythonPackages.esphome
     esphome-device-builder-frontend
 
     aiohttp
@@ -84,7 +84,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace esphome_device_builder/helpers/sibling_cli.py \
-      --replace-fail 'list(_find_sibling_cli("esphome"))' '["${lib.getExe pythonPackages.esphome}"]' \
+      --replace-fail 'list(_find_sibling_cli("esphome"))' '["${lib.getExe esphome}"]' \
       --replace-fail 'list(_find_sibling_cli("esptool"))' '["${lib.getExe esptool}"]'
 
     substituteInPlace esphome_device_builder/controllers/version_history/git_repo.py \
diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 20f39b421573..17c076662365 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  buildFHSEnv,
   python3Packages,
   fetchFromGitHub,
   installShellFiles,
@@ -16,8 +17,44 @@
 
 let
   python = python3Packages.python;
+
+  # The toolchains ESPHome downloads (ESP-IDF, and its own Arduino toolchain
+  # for ESP8266) are built for generic Linux and use the FHS dynamic loader
+  # path, so on Linux the CLI runs in an FHS env, like arduino-cli.
+  wrapInFHSEnv =
+    unwrapped:
+    buildFHSEnv {
+      inherit (unwrapped) pname version meta;
+
+      runScript = lib.getExe unwrapped;
+
+      targetPkgs =
+        pkgs: with pkgs; [
+          zlib
+          zstd
+          ncurses
+          libusb1
+          udev
+        ];
+
+      extraInstallCommands = ''
+        ln -s ${unwrapped}/share $out/share
+      '';
+
+      passthru = {
+        inherit unwrapped;
+        inherit (unwrapped) src tests;
+      };
+    };
+
+  buildEsphome =
+    attrs:
+    let
+      unwrapped = python3Packages.buildPythonApplication attrs;
+    in
+    if stdenv.hostPlatform.isLinux then wrapInFHSEnv unwrapped else unwrapped;
 in
-python3Packages.buildPythonApplication (finalAttrs: {
+buildEsphome (finalAttrs: {
   pname = "esphome";
   version = "2026.11.0";
   pyproject = true;
