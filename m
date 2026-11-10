From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph, gephgui-wry: 5.9.1
Date: Tue, 10 Nov 2026 09:12:39 +0000
Message-ID: <586008.patch.e3f7d373521d@nixpkgs.nixlore.dev>
In-Reply-To: <586008@nixpkgs.nixlore.dev>
References: <586008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586008/commits/e3f7d373521d84e8e5dfd85e39f9152fd95d542a
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update geph and gephgui-wry to adapt to the further changes in 5.9.1
- geph now uses the upstream version number and commit
- gephgui-wry drops macOS support because the manager would be problematic there; please use the official pkg instead
- Improve the module configuration

Assisted-by: omp (deepseek-v4.1-flash)
---
 nixos/modules/services/networking/geph.nix | 216 ++++++++++++++-------
 pkgs/by-name/ge/geph/package.nix           |  80 +++-----
 pkgs/by-name/ge/gephgui-wry/package.nix    | 119 ++++--------
 3 files changed, 215 insertions(+), 200 deletions(-)

diff --git a/nixos/modules/services/networking/geph.nix b/nixos/modules/services/networking/geph.nix
index 731b1e1f2c4d..404045c2acc2 100644
--- a/nixos/modules/services/networking/geph.nix
+++ b/nixos/modules/services/networking/geph.nix
@@ -9,7 +9,7 @@ let
 in
 {
   options.services.geph = {
-    enable = lib.mkEnableOption "geph client daemon";
+    enable = lib.mkEnableOption "the Geph proxy client daemon";
 
     package = lib.mkPackageOption pkgs "geph" { };
 
@@ -19,80 +19,160 @@ in
         absolute = true;
       };
       description = ''
-        Path to the geph config file.
+        Path to the `geph5-client` YAML configuration file, which selects the
+        local SOCKS5/HTTP/PAC listeners and the broker to use.
 
-        This file contain sensitive credentials, so it must not live in the Nix store.
+        It contains account credentials, so it must not be in the Nix store.
       '';
     };
-  };
 
-  config = lib.mkIf cfg.enable {
-    boot.kernelModules = [ "tun" ];
-    networking.firewall.checkReversePath = "loose";
-
-    systemd.services.geph = {
-      description = "geph client daemon";
-      wantedBy = [ "multi-user.target" ];
-      wants = [ "network-online.target" ];
-      after = [ "network-online.target" ];
-      startLimitBurst = 5;
-      startLimitIntervalSec = 20;
-      serviceConfig = {
-        DynamicUser = true;
-        LoadCredential = "geph-config:${cfg.configFile}";
-        ExecStart = "${lib.getExe cfg.package} --config %d/geph-config";
-
-        Restart = "on-failure";
-        RestartSec = 2;
-        LimitNOFILE = 65535;
-
-        StateDirectory = "geph";
-        StateDirectoryMode = "0700";
-        WorkingDirectory = "/var/lib/geph";
-
-        AmbientCapabilities = [
-          "CAP_NET_ADMIN"
-          "CAP_NET_BIND_SERVICE"
-        ];
-        CapabilityBoundingSet = [
-          "CAP_NET_ADMIN"
-          "CAP_NET_BIND_SERVICE"
-        ];
-        DeviceAllow = "/dev/net/tun rw";
-        DevicePolicy = "closed";
-        PrivateUsers = false;
-        PrivateDevices = false;
-        RestrictAddressFamilies = [
-          "AF_UNIX"
-          "AF_INET"
-          "AF_INET6"
-          "AF_NETLINK"
-        ];
-        LockPersonality = true;
-        MemoryDenyWriteExecute = true;
-        NoNewPrivileges = true;
-        PrivateMounts = true;
-        PrivateTmp = true;
-        ProcSubset = "pid";
-        ProtectClock = true;
-        ProtectControlGroups = true;
-        ProtectHome = true;
-        ProtectHostname = true;
-        ProtectKernelLogs = true;
-        ProtectKernelModules = true;
-        ProtectKernelTunables = true;
-        ProtectProc = "invisible";
-        ProtectSystem = "strict";
-        RestrictNamespaces = true;
-        RestrictRealtime = true;
-        RestrictSUIDSGID = true;
-        SystemCallArchitectures = "native";
-        SystemCallFilter = "@system-service";
-        UMask = "0077";
-      };
+    manager = {
+      enable = lib.mkEnableOption ''
+        the privileged Geph manager. It is required by the Geph desktop
+        application and by full-tunnel VPN mode, and configures the system
+        proxy of logged-in users
+      '';
     };
   };
 
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      systemd.services.geph = {
+        description = "Geph proxy client";
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
+        startLimitBurst = 5;
+        startLimitIntervalSec = 20;
+        serviceConfig = {
+          DynamicUser = true;
+          LoadCredential = "geph-config:${cfg.configFile}";
+          ExecStart = "${lib.getExe cfg.package} --config %d/geph-config";
+
+          Restart = "on-failure";
+          RestartSec = 2;
+          LimitNOFILE = 65535;
+
+          StateDirectory = "geph";
+          StateDirectoryMode = "0700";
+          WorkingDirectory = "/var/lib/geph";
+
+          AmbientCapabilities = [ "CAP_NET_BIND_SERVICE" ];
+          CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
+          PrivateDevices = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+          ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = "@system-service";
+          UMask = "0077";
+        };
+      };
+    })
+
+    (lib.mkIf cfg.manager.enable {
+      boot.kernelModules = [ "tun" ];
+
+      users.groups.geph5-daemon = { };
+      users.users.geph5-daemon = {
+        isSystemUser = true;
+        group = "geph5-daemon";
+      };
+
+      systemd.services.geph-manager = {
+        description = "Geph privileged manager";
+        wantedBy = [ "multi-user.target" ];
+        wants = [ "network-online.target" ];
+        after = [ "network-online.target" ];
+        serviceConfig = {
+          ExecStart = "${lib.getExe' cfg.package "geph5"} manager";
+
+          Restart = "always";
+          RestartSec = 2;
+          LimitNOFILE = 65535;
+
+          RuntimeDirectory = "geph";
+          RuntimeDirectoryMode = "0755";
+          StateDirectory = "geph-manager";
+          StateDirectoryMode = "0755";
+          BindPaths = [ "/var/lib/geph-manager:/var/lib/geph" ];
+
+          UMask = "0077";
+
+          CapabilityBoundingSet = [
+            "CAP_CHOWN"
+            "CAP_DAC_OVERRIDE"
+            "CAP_KILL"
+            "CAP_NET_ADMIN"
+            "CAP_SETGID"
+            "CAP_SETUID"
+          ];
+          DeviceAllow = [ "/dev/net/tun rw" ];
+          DevicePolicy = "closed";
+          PrivateDevices = false;
+          PrivateUsers = false;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+            "AF_UNIX"
+          ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateMounts = true;
+          PrivateTmp = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          ReadWritePaths = [ "/home" ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          SystemCallArchitectures = "native";
+          SystemCallFilter = "@system-service";
+        };
+      };
+    })
+
+    {
+      warnings = lib.optional (cfg.enable && cfg.manager.enable) ''
+        services.geph and services.geph.manager are both enabled. While a VPN
+        tunnel is connected the manager listens on 127.0.0.1:9909 (SOCKS5),
+        127.0.0.1:9910 (HTTP) and 127.0.0.1:12223 (PAC). If
+        services.geph.configFile uses any of those ports, one of the two
+        services will fail to bind.
+      '';
+    }
+  ];
+
   meta = {
     maintainers = with lib.maintainers; [
       MCSeekeri
diff --git a/pkgs/by-name/ge/geph/package.nix b/pkgs/by-name/ge/geph/package.nix
index 014f8a9c397c..e809fb995dce 100644
--- a/pkgs/by-name/ge/geph/package.nix
+++ b/pkgs/by-name/ge/geph/package.nix
@@ -3,55 +3,48 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
-  makeBinaryWrapper,
   pkg-config,
   openssl,
   rust-jemalloc-sys-unprefixed,
   sqlite,
-  bash,
-  coreutils,
   iproute2,
-  iptables,
+  nftables,
+  shadow,
+  systemd,
   nix-update-script,
 }:
-let
-  binPath = lib.makeBinPath [
-    bash
-    coreutils
-    iproute2
-    iptables
-  ];
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "geph5";
-  version = "0.2.102";
+  version = "5.9.1";
 
   src = fetchFromGitHub {
     owner = "geph-official";
-    repo = "geph5";
-    rev = "geph5-client-v${finalAttrs.version}";
-    hash = "sha256-E3msw4yG5RxKapHBvhGEVlsJiLgysCgjAtOrJ8fGES0=";
+    repo = "gephgui-pkg";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GP9kLtC3OrwHIfNena/wLDeWLkLGIOtvE5UpNUiSoco=";
+    fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-w+1JLxvflb8PQqNi5MnxoEcWctuaC6Ux3oNYJzB6oaE=";
+  sourceRoot = "${finalAttrs.src.name}/geph5";
+
+  cargoHash = "sha256-5krILNIoc9xtDfSP37xVB+GEegvBGOOPETvMxA9GAVI=";
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace binaries/geph5-client/src/vpn/*.sh \
-      --replace-fail 'PATH=' 'PATH=${binPath}:'
+    substituteInPlace binaries/geph5-app/src/platform.rs \
+      --replace-fail 'run_status("systemctl"' 'run_status("${lib.getExe' systemd "systemctl"}"' \
+      --replace-fail '"useradd",' '"${lib.getExe' shadow "useradd"}",' \
+      --replace-fail '"/usr/sbin/nologin"' '"${shadow}/sbin/nologin"'
 
-    substituteInPlace binaries/geph5-client/src/vpn/linux.rs \
-      --replace-fail 'Command::new("sh")' 'Command::new("${bash}/bin/sh")' \
-      --replace-fail '/usr/bin/env ' '${lib.getExe' coreutils "env"} '
+    substituteInPlace binaries/geph5-app/src/vpn/linux.rs \
+      --replace-fail 'Command::new("nft")' 'Command::new("${lib.getExe nftables}")' \
+      --replace-fail 'run("ip"' 'run("${lib.getExe' iproute2 "ip"}"'
   '';
 
   postInstall = ''
     rm -rf "$out/lib"
   '';
 
-  nativeBuildInputs = [
-    makeBinaryWrapper
-    pkg-config
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     openssl
@@ -64,47 +57,30 @@ rustPlatform.buildRustPackage (finalAttrs: {
     LIBSQLITE3_SYS_USE_PKG_CONFIG = "1";
   };
 
-  buildFeatures = [
-    "aws_lambda"
-    # "windivert" # Only on Windows
-  ];
+  __darwinAllowLocalNetworking = true;
 
   checkFlags = [
-    # Wrong test
-    "--skip=traffcount::tests::test_traffic_count_basic"
-    # Requires network
+    # Need a broker or a peer
+    "--skip=china::tests::resolve_baidu_via_alidns"
     "--skip=dns::tests::resolve_google"
     "--skip=tests::test_clib"
     # Never finish
     "--skip=tests::test_blind_sign"
     "--skip=tests::test_generate_secret_key"
-    "--skip=tests::ping_pong"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Cannot connect to the internet within the macOS sandbox
-    "--skip=tests::test_successful_ping"
-    "--skip=tests::test_failed_ping"
+    "--skip=vpn::macos::discovery::tests::live_physical_service_v4"
+    "--skip=vpn::macos::discovery::tests::live_primary_v4"
   ];
 
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    for program in $out/bin/*; do
-      wrapProgram "$program" --prefix PATH : ${binPath}
-    done
-  '';
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "geph5-client-v(.*)"
-    ];
-  };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
-    homepage = "https://github.com/geph-official/geph5";
-    changelog = "https://github.com/geph-official/geph5/releases/tag/geph5-client-v${finalAttrs.version}";
+    homepage = "https://geph.io";
+    changelog = "https://github.com/geph-official/gephgui-pkg/releases/tag/v${finalAttrs.version}";
     mainProgram = "geph5-client";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin; # VPN mode is not yet available on macOS.
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       penalty1083
diff --git a/pkgs/by-name/ge/gephgui-wry/package.nix b/pkgs/by-name/ge/gephgui-wry/package.nix
index 41941020239b..d7083c596017 100644
--- a/pkgs/by-name/ge/gephgui-wry/package.nix
+++ b/pkgs/by-name/ge/gephgui-wry/package.nix
@@ -3,78 +3,38 @@
   rustPlatform,
   webkitgtk_4_1,
   pkg-config,
-  openssl,
+  geph,
   buildNpmPackage,
   makeDesktopItem,
   fetchFromGitHub,
   nix-update-script,
-  perl,
-  stdenv,
-  glib,
+  gtk3,
+  libayatana-appindicator,
+  xdotool,
   copyDesktopItems,
   wrapGAppsHook4,
 }:
 let
-  pac-cmd = stdenv.mkDerivation {
-    pname = "pac-cmd";
-    version = "0-unstable-2020-01-07";
-
-    src = fetchFromGitHub {
-      owner = "getlantern";
-      repo = "pac-cmd";
-      rev = "495bad48b8601385daa8205ec4db504166dff18b";
-      hash = "sha256-T4g0FR20sOxJ20H4LTmhrA2EsRe8JYXj6MB2ImkbPsY=";
-    };
-
-    postPatch = ''
-      rm binaries/*/pac
-       substituteInPlace Makefile \
-        --replace-fail 'uname -p' 'uname -m' \
-        --replace-fail 'ifneq ($(filter arm%,$(UNAME_P)),)' 'ifneq ($(filter aarch64 arm%,$(UNAME_P)),)'
-    '';
-
-    nativeBuildInputs = [ pkg-config ];
-    buildInputs = [ glib ];
-
-    preBuild = ''
-      mkdir -p binaries/linux_arm
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      install -Dm755 -t $out/bin binaries/*/pac
-
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "Change proxy auto-config settings of operation system";
-      homepage = "https://github.com/getlantern/pac-cmd";
-      license = lib.licenses.asl20;
-      mainProgram = "pac";
-      platforms = lib.platforms.all;
-    };
-  };
-in
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "gephgui-wry";
-  version = "5.7.2";
+  version = "5.9.1";
 
   src = fetchFromGitHub {
     owner = "geph-official";
     repo = "gephgui-pkg";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-uY2m4TXy4+efRC6WzGjB5Vushgj8zkCp0ctnCJAR+FE=";
+    tag = "v${version}";
+    hash = "sha256-GP9kLtC3OrwHIfNena/wLDeWLkLGIOtvE5UpNUiSoco=";
     fetchSubmodules = true;
   };
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gephgui-wry";
+  inherit version src;
 
   gephgui = buildNpmPackage {
     pname = "gephgui";
-    inherit (finalAttrs) version src;
+    inherit version src;
 
-    sourceRoot = "${finalAttrs.src.name}/gephgui-wry/gephgui";
-    npmDepsHash = "sha256-GFeHowIv+TiejSNK6kAGAgYcwc2DHu3c4UBEeTScIPk=";
+    sourceRoot = "${src.name}/gephgui-wry/gephgui";
+    npmDepsHash = "sha256-sSnQ5gsg8LRY8De1jWtZqjxioJW8YSKCPGohCide6eE=";
 
     installPhase = ''
       runHook preInstall
@@ -86,45 +46,45 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  sourceRoot = "${finalAttrs.src.name}/gephgui-wry";
-  cargoHash = "sha256-Ekl03CvM32E3Q86YZL8eBFYAzDcpAXq8yVi2Fg3t5yc=";
+  sourceRoot = "${src.name}/gephgui-wry";
+  cargoHash = "sha256-+hnZAioFP2eRj5U0F190VESK7tyrdbzIsqERMupdssU=";
+
+  postPatch = ''
+    substituteInPlace src/main.rs \
+      --replace-fail 'std::env::var("FLATPAK_ID").is_err()' 'false'
+  '';
+
+  env.VERSION = version;
 
   nativeBuildInputs = [
-    pkg-config
-    perl
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
     copyDesktopItems
+    pkg-config
     wrapGAppsHook4
   ];
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ webkitgtk_4_1 ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ openssl ];
+  buildInputs = [
+    gtk3
+    libayatana-appindicator
+    webkitgtk_4_1
+    xdotool
+  ];
 
   preBuild = ''
     cp -r ${finalAttrs.gephgui}/ gephgui/dist/
   '';
 
-  postInstall =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      install -m 444 -D gephgui/public/gephlogo.png $out/share/icons/hicolor/512x512/apps/geph.png
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p "$out/Applications"
-      cp -a ../macos/template.app "$out/Applications/Geph.app"
-      chmod -R u+w "$out/Applications/Geph.app"
-      install -Dm755 "$out/bin/gephgui-wry" "$out/Applications/Geph.app/Contents/MacOS/bin/gephgui-wry"
-      ln -s "$out/Applications/Geph.app/Contents/MacOS/entrypoint" "$out/bin/Geph"
-    '';
+  postInstall = ''
+    install -m 444 -D gephgui/public/gephlogo.png $out/share/icons/hicolor/512x512/apps/geph.png
+  '';
 
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+  preFixup = ''
     gappsWrapperArgs+=(
-      --suffix PATH : ${lib.makeBinPath [ pac-cmd ]}
+      --prefix PATH : ${lib.makeBinPath [ geph ]}
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libayatana-appindicator ]}
     )
   '';
 
-  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+  desktopItems = [
     (makeDesktopItem {
       name = "Geph";
       desktopName = "Geph";
@@ -137,7 +97,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   passthru = {
-    inherit pac-cmd;
     inherit (finalAttrs) gephgui;
     updateScript = nix-update-script {
       extraArgs = [
@@ -149,8 +108,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Modular Internet censorship circumvention system designed specifically to deal with national filtering";
     homepage = "https://github.com/geph-official/gephgui-wry";
-    mainProgram = if stdenv.hostPlatform.isDarwin then "Geph" else "gephgui-wry";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "gephgui-wry";
+    platforms = lib.platforms.linux;
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
       penalty1083
