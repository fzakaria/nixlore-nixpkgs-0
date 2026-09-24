From: "Pavel Shirshov" <pshirshov@eml.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: provision writable state and add NixOS service
Date: Thu, 24 Sep 2026 14:58:29 +0000
Message-ID: <566538.patch.50444b5b11c6@nixpkgs.nixlore.dev>
In-Reply-To: <566538@nixpkgs.nixlore.dev>
References: <566538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566538/commits/50444b5b11c60331dea88c16de38f7ee2a221745
X-GitHub-Login: autopeasant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #566535
---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/hardware/openlinkhub.nix | 40 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/openlinkhub.nix                   | 22 ++++++++++
 pkgs/by-name/op/openlinkhub/launcher.sh       |  9 +++++
 pkgs/by-name/op/openlinkhub/package.nix       | 24 +++++++++--
 pkgs/by-name/op/openlinkhub/provision.sh      | 18 +++++++++
 7 files changed, 112 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/hardware/openlinkhub.nix
 create mode 100644 nixos/tests/openlinkhub.nix
 create mode 100644 pkgs/by-name/op/openlinkhub/launcher.sh
 create mode 100644 pkgs/by-name/op/openlinkhub/provision.sh

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..56acccf38616 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -719,6 +719,7 @@
   ./services/hardware/monado.nix
   ./services/hardware/nvidia-container-toolkit
   ./services/hardware/nvidia-optimus.nix
+  ./services/hardware/openlinkhub.nix
   ./services/hardware/openrgb.nix
   ./services/hardware/pcscd.nix
   ./services/hardware/pdudaemon.nix
diff --git a/nixos/modules/services/hardware/openlinkhub.nix b/nixos/modules/services/hardware/openlinkhub.nix
new file mode 100644
index 000000000000..e3e65ad63843
--- /dev/null
+++ b/nixos/modules/services/hardware/openlinkhub.nix
@@ -0,0 +1,40 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.openlinkhub;
+in
+{
+  options.services.openlinkhub = {
+    enable = lib.mkEnableOption "OpenLinkHub device controller and WebUI";
+    package = lib.mkPackageOption pkgs "openlinkhub" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.groups.openlinkhub = { };
+    users.users.openlinkhub = {
+      isSystemUser = true;
+      group = "openlinkhub";
+    };
+
+    services.udev.packages = [ cfg.package ];
+
+    systemd.services.openlinkhub = {
+      description = "OpenLinkHub device controller and WebUI";
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        User = "openlinkhub";
+        Group = "openlinkhub";
+        StateDirectory = "openlinkhub";
+        WorkingDirectory = "/var/lib/openlinkhub";
+        ExecStartPre = "${cfg.package.provision} /var/lib/openlinkhub";
+        ExecStart = "${cfg.package}/opt/OpenLinkHub/OpenLinkHub";
+        Restart = "on-failure";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..2701a38eed6a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1403,6 +1403,7 @@ in
   openbao = runTest ./openbao.nix;
   opencloud = runTest ./opencloud.nix;
   openldap = runTest ./openldap.nix;
+  openlinkhub = runTest ./openlinkhub.nix;
   openresty-lua = runTest ./openresty-lua.nix;
   opensearch = discoverTests (import ./opensearch.nix);
   opensearch-dashboards = handleTest ./opensearch-dashboards.nix { };
diff --git a/nixos/tests/openlinkhub.nix b/nixos/tests/openlinkhub.nix
new file mode 100644
index 000000000000..c8db8a463372
--- /dev/null
+++ b/nixos/tests/openlinkhub.nix
@@ -0,0 +1,22 @@
+{ pkgs, ... }:
+{
+  name = "openlinkhub";
+
+  nodes.machine = {
+    services.openlinkhub.enable = true;
+    environment.systemPackages = [ pkgs.curl ];
+  };
+
+  testScript = ''
+    machine.wait_for_unit("openlinkhub.service")
+    machine.wait_until_succeeds("curl --fail --silent http://127.0.0.1:27003/ >/dev/null")
+    machine.succeed("systemctl is-active --quiet openlinkhub.service")
+    machine.succeed("test $(stat -c %a /var/lib/openlinkhub/database/keyboard/k100.json) = 644")
+    machine.succeed("printf 'user state' > /var/lib/openlinkhub/database/profiles/provision-test")
+    machine.succeed("ln -sfnT /tmp /var/lib/openlinkhub/static")
+    machine.succeed("systemctl restart openlinkhub.service")
+    machine.wait_until_succeeds("curl --fail --silent http://127.0.0.1:27003/ >/dev/null")
+    machine.succeed("readlink /var/lib/openlinkhub/static | grep -Fx ${pkgs.openlinkhub.assets.static}")
+    machine.succeed("grep -Fx 'user state' /var/lib/openlinkhub/database/profiles/provision-test")
+  '';
+}
diff --git a/pkgs/by-name/op/openlinkhub/launcher.sh b/pkgs/by-name/op/openlinkhub/launcher.sh
new file mode 100644
index 000000000000..bb539cb1cf40
--- /dev/null
+++ b/pkgs/by-name/op/openlinkhub/launcher.sh
@@ -0,0 +1,9 @@
+#!/bin/sh
+set -eu
+
+state_home="${XDG_STATE_HOME:-${HOME:?HOME must be set}/.local/state}"
+state_dir="$state_home/openlinkhub"
+@coreutils@/mkdir -p "$state_dir"
+@out@/libexec/openlinkhub-provision "$state_dir"
+cd "$state_dir"
+exec @out@/opt/OpenLinkHub/OpenLinkHub
diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index b87eaf9778a2..b1542f21a76e 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -1,8 +1,10 @@
 {
   lib,
   buildGoModule,
+  coreutils,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
   pkg-config,
   pipewire,
   udev,
@@ -41,13 +43,29 @@ buildGoModule (finalAttrs: {
 
     cp -rt $out/opt/OpenLinkHub database static web
 
-    mkdir -p $out/bin
-    ln -st $out/bin $out/opt/OpenLinkHub/OpenLinkHub
+    install -Dm 755 ${./provision.sh} $out/libexec/openlinkhub-provision
+    install -Dm 755 ${./launcher.sh} $out/bin/OpenLinkHub
+    substituteInPlace $out/libexec/openlinkhub-provision \
+      --replace-fail '@coreutils@' '${coreutils}/bin' \
+      --replace-fail '@version@' '${finalAttrs.version}' \
+      --replace-fail '@out@' "$out"
+    substituteInPlace $out/bin/OpenLinkHub \
+      --replace-fail '@coreutils@' '${coreutils}/bin' \
+      --replace-fail '@out@' "$out"
 
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) openlinkhub; };
+    assets = {
+      static = "${finalAttrs.finalPackage}/opt/OpenLinkHub/static";
+      web = "${finalAttrs.finalPackage}/opt/OpenLinkHub/web";
+      database = "${finalAttrs.finalPackage}/opt/OpenLinkHub/database";
+    };
+    provision = "${finalAttrs.finalPackage}/libexec/openlinkhub-provision";
+  };
 
   meta = {
     homepage = "https://github.com/jurkovic-nikola/OpenLinkHub";
diff --git a/pkgs/by-name/op/openlinkhub/provision.sh b/pkgs/by-name/op/openlinkhub/provision.sh
new file mode 100644
index 000000000000..a978f1076d9c
--- /dev/null
+++ b/pkgs/by-name/op/openlinkhub/provision.sh
@@ -0,0 +1,18 @@
+#!/bin/sh
+set -eu
+
+cd "$1"
+
+@coreutils@/ln -sfnT @out@/opt/OpenLinkHub/static static
+@coreutils@/ln -sfnT @out@/opt/OpenLinkHub/web web
+
+@coreutils@/mkdir -p database
+@coreutils@/cp -rn --no-preserve=mode,ownership @out@/opt/OpenLinkHub/database/. database/
+
+for name in config.json dashboard.json display.json; do
+  if [ -f "@out@/opt/OpenLinkHub/$name" ] && [ ! -e "$name" ]; then
+    @coreutils@/cp --no-preserve=mode,ownership "@out@/opt/OpenLinkHub/$name" "$name"
+  fi
+done
+
+@coreutils@/printf '%s\n' '@version@' > .package-version
