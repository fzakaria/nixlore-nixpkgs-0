From: "Ludovic Ortega" <ludovic.ortega@adminafk.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyseerr: rename jellyseerr to seerr
Date: Wed, 08 Oct 2025 22:23:15 +0000
Message-ID: <450093.patch.ddf6b00588eb@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093/commits/ddf6b00588eb8500e04d22baf066fa75ab7a3a89
X-GitHub-Login: M0NsTeRRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovic Ortega <ludovic.ortega@adminafk.fr>
---
 nixos/modules/module-list.nix              |   2 +-
 nixos/modules/services/misc/jellyseerr.nix |  73 ---------------
 nixos/modules/services/misc/seerr.nix      |  73 +++++++++++++++
 nixos/tests/all-tests.nix                  |   2 +-
 nixos/tests/jellyseerr.nix                 |  18 ----
 nixos/tests/seerr.nix                      |  18 ++++
 pkgs/by-name/je/jellyseerr/package.nix     | 104 ---------------------
 pkgs/by-name/se/seerr/package.nix          |  97 +++++++++++++++++++
 8 files changed, 190 insertions(+), 197 deletions(-)
 delete mode 100644 nixos/modules/services/misc/jellyseerr.nix
 create mode 100644 nixos/modules/services/misc/seerr.nix
 delete mode 100644 nixos/tests/jellyseerr.nix
 create mode 100644 nixos/tests/seerr.nix
 delete mode 100644 pkgs/by-name/je/jellyseerr/package.nix
 create mode 100644 pkgs/by-name/se/seerr/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cdd258e5b176..31f1e5d88d86 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -876,7 +876,6 @@
   ./services/misc/irkerd.nix
   ./services/misc/jackett.nix
   ./services/misc/jellyfin.nix
-  ./services/misc/jellyseerr.nix
   ./services/misc/klipper.nix
   ./services/misc/languagetool.nix
   ./services/misc/leaps.nix
@@ -941,6 +940,7 @@
   ./services/misc/rumno.nix
   ./services/misc/safeeyes.nix
   ./services/misc/sdrplay.nix
+  ./services/misc/seerr.nix
   ./services/misc/servarr/lidarr.nix
   ./services/misc/servarr/prowlarr.nix
   ./services/misc/servarr/radarr.nix
diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
deleted file mode 100644
index e1276c1937bf..000000000000
--- a/nixos/modules/services/misc/jellyseerr.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
-let
-  cfg = config.services.jellyseerr;
-in
-{
-  meta.maintainers = [ lib.maintainers.camillemndn ];
-
-  options.services.jellyseerr = {
-    enable = lib.mkEnableOption "Jellyseerr, a requests manager for Jellyfin";
-    package = lib.mkPackageOption pkgs "jellyseerr" { };
-
-    openFirewall = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = "Open port in the firewall for the Jellyseerr web interface.";
-    };
-
-    port = lib.mkOption {
-      type = lib.types.port;
-      default = 5055;
-      description = "The port which the Jellyseerr web UI should listen to.";
-    };
-
-    configDir = lib.mkOption {
-      type = lib.types.path;
-      default = "/var/lib/jellyseerr/config";
-      description = "Config data directory";
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    systemd.services.jellyseerr = {
-      description = "Jellyseerr, a requests manager for Jellyfin";
-      after = [ "network.target" ];
-      wantedBy = [ "multi-user.target" ];
-      environment = {
-        PORT = toString cfg.port;
-        CONFIG_DIRECTORY = cfg.configDir;
-      };
-      serviceConfig = {
-        Type = "exec";
-        StateDirectory = "jellyseerr";
-        DynamicUser = true;
-        ExecStart = lib.getExe cfg.package;
-        Restart = "on-failure";
-        ProtectHome = true;
-        ProtectSystem = "strict";
-        PrivateTmp = true;
-        PrivateDevices = true;
-        ProtectHostname = true;
-        ProtectClock = true;
-        ProtectKernelTunables = true;
-        ProtectKernelModules = true;
-        ProtectKernelLogs = true;
-        ProtectControlGroups = true;
-        NoNewPrivileges = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        RemoveIPC = true;
-        PrivateMounts = true;
-      };
-    };
-
-    networking.firewall = lib.mkIf cfg.openFirewall {
-      allowedTCPPorts = [ cfg.port ];
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/seerr.nix b/nixos/modules/services/misc/seerr.nix
new file mode 100644
index 000000000000..f771dddb6ec4
--- /dev/null
+++ b/nixos/modules/services/misc/seerr.nix
@@ -0,0 +1,73 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.seerr;
+in
+{
+  meta.maintainers = [ lib.maintainers.camillemndn ];
+
+  options.services.seerr = {
+    enable = lib.mkEnableOption ''Seerr, a requests manager for Jellyfin'';
+    package = lib.mkPackageOption pkgs "seerr" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''Open port in the firewall for the Seerr web interface.'';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5055;
+      description = ''The port which the Seerr web UI should listen to.'';
+    };
+
+    configDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/seerr/config";
+      description = "Config data directory";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.seerr = {
+      description = "Seerr, a requests manager for Jellyfin";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = {
+        PORT = toString cfg.port;
+        CONFIG_DIRECTORY = cfg.configDir;
+      };
+      serviceConfig = {
+        Type = "exec";
+        StateDirectory = "seerr";
+        DynamicUser = true;
+        ExecStart = lib.getExe cfg.package;
+        Restart = "on-failure";
+        ProtectHome = true;
+        ProtectSystem = "strict";
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectHostname = true;
+        ProtectClock = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        NoNewPrivileges = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        RemoveIPC = true;
+        PrivateMounts = true;
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9cefb763d6b6..7b2bbc7fe4f0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -799,7 +799,6 @@ in
   isso = runTest ./isso.nix;
   jackett = runTest ./jackett.nix;
   jellyfin = runTest ./jellyfin.nix;
-  jellyseerr = runTest ./jellyseerr.nix;
   jenkins = runTest ./jenkins.nix;
   jenkins-cli = runTest ./jenkins-cli.nix;
   jibri = runTest ./jibri.nix;
@@ -1437,6 +1436,7 @@ in
   sdl3 = runTest ./sdl3.nix;
   searx = runTest ./searx.nix;
   seatd = runTest ./seatd.nix;
+  seerr = runTest ./seerr.nix;
   send = runTest ./send.nix;
   service-runner = runTest ./service-runner.nix;
   servo = runTest ./servo.nix;
diff --git a/nixos/tests/jellyseerr.nix b/nixos/tests/jellyseerr.nix
deleted file mode 100644
index 6fb0c2c9dd4b..000000000000
--- a/nixos/tests/jellyseerr.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{ lib, ... }:
-{
-  name = "jellyseerr";
-  meta.maintainers = with lib.maintainers; [ matteopacini ];
-
-  nodes.machine =
-    { pkgs, ... }:
-    {
-      services.jellyseerr.enable = true;
-    };
-
-  testScript = ''
-    machine.start()
-    machine.wait_for_unit("jellyseerr.service")
-    machine.wait_for_open_port(5055)
-    machine.succeed("curl --fail http://localhost:5055/")
-  '';
-}
diff --git a/nixos/tests/seerr.nix b/nixos/tests/seerr.nix
new file mode 100644
index 000000000000..7fc2aef08219
--- /dev/null
+++ b/nixos/tests/seerr.nix
@@ -0,0 +1,18 @@
+{ lib, ... }:
+{
+  name = "seerr";
+  meta.maintainers = with lib.maintainers; [ matteopacini ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.seerr.enable = true;
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("seerr.service")
+    machine.wait_for_open_port(5055)
+    machine.succeed("curl --fail http://localhost:5055/")
+  '';
+}
diff --git a/pkgs/by-name/je/jellyseerr/package.nix b/pkgs/by-name/je/jellyseerr/package.nix
deleted file mode 100644
index 130986325b0b..000000000000
--- a/pkgs/by-name/je/jellyseerr/package.nix
+++ /dev/null
@@ -1,104 +0,0 @@
-{
-  lib,
-  pnpm_9,
-  fetchPnpmDeps,
-  pnpmConfigHook,
-  fetchFromGitHub,
-  stdenv,
-  makeWrapper,
-  nodejs_22,
-  python3,
-  python3Packages,
-  sqlite,
-  nix-update-script,
-  nixosTests,
-}:
-
-let
-  nodejs = nodejs_22;
-  pnpm = pnpm_9.override { inherit nodejs; };
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "jellyseerr";
-  version = "2.7.3";
-
-  src = fetchFromGitHub {
-    owner = "Fallenbagel";
-    repo = "jellyseerr";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-a3lhQ33Zb+vSu1sQjuqO3bITiQEIOVyFTecmJAhJROU=";
-  };
-
-  pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
-    inherit pnpm;
-    fetcherVersion = 1;
-    hash = "sha256-3df72m/ARgfelBLE6Bhi8+ThHytowVOBL2Ndk7auDgg=";
-  };
-
-  buildInputs = [ sqlite ];
-
-  nativeBuildInputs = [
-    python3
-    python3Packages.distutils
-    nodejs
-    makeWrapper
-    pnpmConfigHook
-    pnpm
-  ];
-
-  preBuild = ''
-    export npm_config_nodedir=${nodejs}
-    pushd node_modules
-    pnpm rebuild bcrypt sqlite3
-    popd
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    pnpm build
-    CI=true pnpm prune --prod --ignore-scripts
-    rm -rf .next/cache
-
-    # Clean up broken symlinks left behind by `pnpm prune`
-    # https://github.com/pnpm/pnpm/issues/3645
-    find node_modules -xtype l -delete
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share
-    cp -r -t $out/share .next node_modules dist public package.json jellyseerr-api.yml
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    mkdir -p $out/bin
-    makeWrapper '${nodejs}/bin/node' "$out/bin/jellyseerr" \
-      --add-flags "$out/share/dist/index.js" \
-      --chdir "$out/share" \
-      --set NODE_ENV production
-  '';
-
-  passthru = {
-    inherit (nixosTests) jellyseerr;
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Fork of overseerr for jellyfin support";
-    homepage = "https://github.com/Fallenbagel/jellyseerr";
-    longDescription = ''
-      Jellyseerr is a free and open source software application for managing
-      requests for your media library. It is a a fork of Overseerr built to
-      bring support for Jellyfin & Emby media servers!
-    '';
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.camillemndn ];
-    platforms = lib.platforms.linux;
-    mainProgram = "jellyseerr";
-  };
-})
diff --git a/pkgs/by-name/se/seerr/package.nix b/pkgs/by-name/se/seerr/package.nix
new file mode 100644
index 000000000000..71de7fe20e7a
--- /dev/null
+++ b/pkgs/by-name/se/seerr/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  pnpm_10,
+  fetchFromGitHub,
+  stdenv,
+  makeWrapper,
+  nodejs_22,
+  python3,
+  python3Packages,
+  sqlite,
+  nix-update-script,
+  nixosTests,
+}:
+
+let
+  nodejs = nodejs_22;
+  pnpm = pnpm_10.override { inherit nodejs; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "seerr";
+  version = "2.7.3";
+
+  src = fetchFromGitHub {
+    owner = "seerr-team";
+    repo = "seerr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-a3lhQ33Zb+vSu1sQjuqO3bITiQEIOVyFTecmJAhJROU=";
+  };
+
+  pnpmDeps = pnpm.fetchDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    fetcherVersion = 1;
+    hash = "sha256-3df72m/ARgfelBLE6Bhi8+ThHytowVOBL2Ndk7auDgg=";
+  };
+
+  buildInputs = [ sqlite ];
+
+  nativeBuildInputs = [
+    python3
+    python3Packages.distutils
+    nodejs
+    makeWrapper
+    pnpm.configHook
+    pnpm
+  ];
+
+  preBuild = ''
+    export npm_config_nodedir=${nodejs}
+    pushd node_modules
+    pnpm rebuild bcrypt sqlite3
+    popd
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm build
+    CI=true pnpm prune --prod --ignore-scripts
+    rm -rf .next/cache
+
+    # Clean up broken symlinks left behind by `pnpm prune`
+    # https://github.com/pnpm/pnpm/issues/3645
+    find node_modules -xtype l -delete
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share
+    cp -r -t $out/share .next node_modules dist public package.json seerr-api.yml
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/bin
+    makeWrapper '${nodejs}/bin/node' "$out/bin/seerr" \
+      --add-flags "$out/share/dist/index.js" \
+      --chdir "$out/share" \
+      --set NODE_ENV production
+  '';
+
+  passthru = {
+    inherit (nixosTests) seerr;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Open-source media request and discovery manager for Jellyfin, Plex, and Emby";
+    homepage = "https://github.com/seerr-team/seerr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.camillemndn ];
+    platforms = lib.platforms.linux;
+    mainProgram = "seerr";
+  };
+})
