From: "Daniel Miller" <daniel@matv.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windscribe: init at 2.23.12
Date: Tue, 07 Apr 2026 04:33:37 +0000
Message-ID: <507477.patch.1b45d07a431d@nixpkgs.nixlore.dev>
In-Reply-To: <507477@nixpkgs.nixlore.dev>
References: <507477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507477/commits/1b45d07a431df2ebf8061f446a1f55a2f9269ca3
X-GitHub-Login: syntheit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds the .deb-repackaged windscribe VPN client (x86_64-linux and
aarch64-linux), a nixos module driving the helper service via
BindReadOnlyPaths and a setgid wrapper for the group-gated helper
socket, and a functional nixos test that exercises the setgid path.
adds syntheit to maintainers.
---
 maintainers/maintainer-list.nix               |   6 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/networking/windscribe.nix        | 148 ++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/windscribe.nix                    | 100 ++++++++
 pkgs/by-name/wi/windscribe/package.nix        | 217 ++++++++++++++++++
 6 files changed, 473 insertions(+)
 create mode 100644 nixos/modules/services/networking/windscribe.nix
 create mode 100644 nixos/tests/windscribe.nix
 create mode 100644 pkgs/by-name/wi/windscribe/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 63ef1e025c0d..c47e2722c70d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27378,6 +27378,12 @@
     githubId = 12595971;
     name = "Guillaume Girol";
   };
+  syntheit = {
+    email = "daniel@matv.io";
+    github = "syntheit";
+    githubId = 96559325;
+    name = "Daniel Miller";
+  };
   sysedwinistrator = {
     email = "edwin.mowen@gmail.com";
     github = "sysedwinistrator";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index de6172266d5e..ace8aea7fa07 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1475,6 +1475,7 @@
   ./services/networking/wg-quick.nix
   ./services/networking/wgautomesh.nix
   ./services/networking/whoogle-search.nix
+  ./services/networking/windscribe.nix
   ./services/networking/wireguard-networkd.nix
   ./services/networking/wireguard.nix
   ./services/networking/wpa_supplicant.nix
diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
new file mode 100644
index 000000000000..f7ff3a14eb11
--- /dev/null
+++ b/nixos/modules/services/networking/windscribe.nix
@@ -0,0 +1,148 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.windscribe;
+in
+{
+  options.services.windscribe = {
+    enable = lib.mkEnableOption "Windscribe VPN";
+
+    package = lib.mkPackageOption pkgs "windscribe" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # The bundled Go binaries (windscribewstunnel, windscribeamneziawg,
+    # windscribectrld) are Windscribe-specific forks and ship with the standard
+    # /lib64/ld-linux-x86-64.so.2 interpreter. They are restored unpatched after
+    # autoPatchelf because the Go runtime crashes when the dynamic linker is
+    # rewritten; nix-ld provides the interpreter path so they can be exec'd.
+    programs.nix-ld.enable = true;
+
+    # The helper listens on a 0770 root:windscribe unix socket
+    # (/var/run/windscribe/helper.sock). The GUI/CLI reach it by running
+    # setgid "windscribe" so they inherit egid=windscribe - exactly what the
+    # upstream .deb does in its postinst:
+    #   chgrp windscribe /opt/windscribe/Windscribe && chmod 2755 ...
+    # The app connects with the inherited group, then drops it (dropHelperGroup).
+    #
+    # cap_setgid does NOT work here: the app never calls setgid() to *raise*
+    # into the windscribe group before connecting (it only ever drops the
+    # group), so the capability is never exercised and connect() gets EACCES,
+    # which surfaces as "Timed out connecting to helper socket" / "app did not
+    # start in time".
+    security.wrappers = {
+      windscribe = {
+        source = "${cfg.package}/opt/windscribe/Windscribe";
+        owner = "root";
+        group = "windscribe";
+        setgid = true;
+      };
+      windscribe-cli = {
+        source = "${cfg.package}/opt/windscribe/windscribe-cli";
+        owner = "root";
+        group = "windscribe";
+        setgid = true;
+      };
+    };
+
+    systemd.tmpfiles.settings."10-windscribe" = {
+      "/etc/windscribe".d = {
+        mode = "0755";
+        user = "root";
+        group = "root";
+      };
+      "/etc/windscribe/platform".f = {
+        mode = "0644";
+        user = "root";
+        group = "root";
+        argument = "linux_deb_x64";
+      };
+      "/etc/windscribe/autostart".d = {
+        mode = "0755";
+        user = "root";
+        group = "root";
+      };
+      "/etc/windscribe/autostart/windscribe.desktop"."L+".argument =
+        "${cfg.package}/etc/xdg/autostart/windscribe.desktop";
+      "/var/log/windscribe".d = {
+        mode = "0755";
+        user = "root";
+        group = "root";
+      };
+      "/var/tmp/windscribe".d = {
+        mode = "0755";
+        user = "root";
+        group = "root";
+      };
+      # The update-systemd-resolved DNS script writes config here.
+      "/usr/local/lib/systemd/resolved.conf.d".d = {
+        mode = "0755";
+        user = "root";
+        group = "root";
+      };
+      # Bind-mount target for the helper service.
+      "/opt/windscribe".d = {
+        mode = "0755";
+        user = "root";
+        group = "root";
+      };
+    };
+
+    # The helper creates these imperatively via groupadd/useradd at startup;
+    # declare them so they exist before the helper starts.
+    users.groups.windscribe = { };
+    users.users.windscribe = {
+      isSystemUser = true;
+      group = "windscribe";
+      home = "/var/lib/windscribe";
+      createHome = true;
+    };
+
+    # Windscribe helper daemon - runs as root, manages firewall rules and
+    # VPN tunnels. The GUI/CLI connects via /var/run/windscribe/helper.sock.
+    systemd.services.windscribe-helper = {
+      description = "Windscribe helper service";
+      before = [ "network-pre.target" ];
+      wants = [ "network-pre.target" ];
+      wantedBy = [ "multi-user.target" ];
+      # /run/wrappers provides setuid sudo, which the helper invokes to drop
+      # privileges when starting stunnel/wstunnel for Stealth and WStunnel protocols.
+      path = [
+        "/run/wrappers"
+      ]
+      ++ (with pkgs; [
+        iptables
+        iproute2
+        systemd
+        util-linux
+        kmod
+        gnused
+        gawk
+        gnugrep
+        coreutils
+        e2fsprogs
+        wireguard-tools
+        shadow
+      ]);
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "/opt/windscribe/helper";
+        Restart = "on-failure";
+        # The helper validates child-process paths via realpath() against
+        # /opt/windscribe. realpath() is transparent to mount points but
+        # resolves through symlinks, so a bind mount is required (a symlink
+        # to the store path would resolve to /nix/store/... and fail the check).
+        BindReadOnlyPaths = [ "${cfg.package}/opt/windscribe:/opt/windscribe" ];
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ syntheit ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 3dc717dbd2d2..41c036dfdb7a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1870,6 +1870,7 @@ in
     inherit pkgs runTest;
     inherit (pkgs) lib;
   };
+  windscribe = runTest ./windscribe.nix;
   wine = handleTest ./wine.nix { };
   wireguard = import ./wireguard {
     inherit pkgs runTest;
diff --git a/nixos/tests/windscribe.nix b/nixos/tests/windscribe.nix
new file mode 100644
index 000000000000..d27ad8a86ba9
--- /dev/null
+++ b/nixos/tests/windscribe.nix
@@ -0,0 +1,100 @@
+{ lib, ... }:
+
+{
+  name = "windscribe";
+
+  meta.maintainers = with lib.maintainers; [ syntheit ];
+
+  nodes.machine =
+    { pkgs, config, ... }:
+    let
+      # Connects to the helper's unix socket. Exits 0 on success, 1 on any
+      # error (EACCES for a caller not in the windscribe group, ECONNREFUSED if
+      # nothing is listening, ...). Written in Python, not shell: a setgid bash
+      # would drop egid back to the real gid (its privileged-mode guard),
+      # masking the very group the setgid wrapper grants - the real GUI is a
+      # compiled binary and keeps the group.
+      helperProbe = pkgs.writeScript "windscribe-helper-probe" ''
+        #!${pkgs.python3}/bin/python3
+        import socket, sys
+        s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
+        try:
+            s.connect("/var/run/windscribe/helper.sock")
+        except OSError as e:
+            print("connect failed:", e)
+            sys.exit(1)
+        print("connected")
+      '';
+    in
+    {
+      services.windscribe.enable = true;
+
+      # A desktop user who is NOT in the windscribe group - mirrors how someone
+      # actually launches the GUI.
+      users.users.alice.isNormalUser = true;
+
+      # At runtime the bundled binaries live only inside the helper service's
+      # BindReadOnlyPaths mount namespace (/opt/windscribe is an empty dir in
+      # the global namespace). Expose the package tree at a stable path so the
+      # test can exercise those binaries directly.
+      environment.etc."windscribe-package".source = config.services.windscribe.package;
+
+      # Plain (no setgid) copy of the probe, to confirm the helper socket is
+      # genuinely group-gated for a non-member.
+      environment.etc."windscribe-helper-probe" = {
+        source = helperProbe;
+        mode = "0755";
+      };
+
+      # setgid-"windscribe" copy of the same probe, built with the very
+      # security.wrappers mechanism the module uses for the GUI. Proves a
+      # non-member gains egid=windscribe and can reach the socket.
+      security.wrappers.windscribe-helper-probe = {
+        source = helperProbe;
+        owner = "root";
+        group = "windscribe";
+        setgid = true;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("windscribe-helper.service")
+    machine.wait_for_file("/var/run/windscribe/helper.sock")
+
+    pkg = "/etc/windscribe-package/opt/windscribe"
+
+    # The bundled OpenVPN binary must actually load and run - this exercises
+    # the autoPatchelf'd interpreter, rpath, and the bundled libcrypto/libssl
+    # in $out/opt/windscribe/lib.
+    machine.succeed(f"{pkg}/windscribeopenvpn --version")
+
+    # The Go wstunnel is intentionally unpatched and relies on nix-ld for
+    # /lib64/ld-linux-x86-64.so.2. Regression check for the segfault that
+    # autoPatchelf would otherwise introduce in the Go runtime.
+    machine.succeed(f"{pkg}/windscribewstunnel --version")
+
+    # The CLI wrapper resolves through security.wrappers (setgid'd copy in
+    # /run/wrappers/bin). --help exits 0 without requiring an account or display.
+    machine.succeed("windscribe-cli --help")
+
+    # --- Helper socket access (regression guard for the GUI startup hang) ---
+    # The helper socket is 0770 root:windscribe; the GUI/CLI reach it by running
+    # setgid "windscribe" (as the upstream .deb does with `chmod 2755 && chgrp
+    # windscribe`). cap_setgid does NOT work here: the app never raises into the
+    # group, it only ever drops it, so connect() gets EACCES, surfacing as
+    # "Timed out connecting to helper socket" / "app did not start in time".
+
+    # The GUI and CLI wrappers must carry the setgid bit and group "windscribe".
+    for prog in ["windscribe", "windscribe-cli"]:
+        machine.succeed(f"test -g /run/wrappers/bin/{prog}")
+        gid = machine.succeed(f"stat -c %G /run/wrappers/bin/{prog}").strip()
+        assert gid == "windscribe", f"{prog} wrapper group is {gid!r}, expected windscribe"
+
+    # A non-member connecting directly is denied - proves the socket is really
+    # group-gated (otherwise the check below would pass vacuously).
+    machine.fail("su alice -c /etc/windscribe-helper-probe")
+
+    # The same user, launched through a setgid-"windscribe" wrapper, connects.
+    machine.succeed("su alice -c /run/wrappers/bin/windscribe-helper-probe")
+  '';
+}
diff --git a/pkgs/by-name/wi/windscribe/package.nix b/pkgs/by-name/wi/windscribe/package.nix
new file mode 100644
index 000000000000..a2a3de31db03
--- /dev/null
+++ b/pkgs/by-name/wi/windscribe/package.nix
@@ -0,0 +1,217 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  nixosTests,
+  autoPatchelfHook,
+  makeWrapper,
+  # GUI dependencies (linked)
+  dbus,
+  glib,
+  brotli,
+  libdrm,
+  libxcb,
+  libx11,
+  libxcb-wm,
+  libxcb-image,
+  libxcb-keysyms,
+  libxcb-render-util,
+  libxcb-cursor,
+  libxcb-util,
+  libxkbcommon,
+  wayland,
+  libglvnd,
+  harfbuzz,
+  freetype,
+  fontconfig,
+  zstd,
+  pcre2,
+  # OpenVPN dependencies
+  libnl,
+  libcap_ng,
+  acl,
+  # Runtime tools used by helper scripts
+  iptables,
+  iproute2,
+  systemd,
+  util-linux,
+  kmod,
+  gnused,
+  gawk,
+  gnugrep,
+  coreutils,
+  e2fsprogs,
+  wireguard-tools,
+}:
+
+let
+  # Upstream ships per-arch .deb builds under identical layouts. The GUI, CLI,
+  # helper and openvpn binaries are dynamically linked on both arches (aarch64
+  # uses /lib/ld-linux-aarch64.so.1; amd64 uses /lib64/ld-linux-x86-64.so.2 —
+  # nix-ld provides both). The bundled Go binaries are dynamically linked on
+  # amd64 (so restoreGoBinaries below matters) and statically linked on
+  # aarch64 (autoPatchelf ignores them; the restore is a harmless no-op).
+  sources = {
+    x86_64-linux = {
+      urlArch = "amd64";
+      hash = "sha256-YySYUm5URisCVyO9RL+89gMkQn7C3nToVwujAfArIy4=";
+    };
+    aarch64-linux = {
+      urlArch = "arm64";
+      hash = "sha256-ZpO9BT9xXMXiqGtSrgx7ghTyiDsLUhq7PpgGw8be4Ak=";
+    };
+  };
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "windscribe: unsupported system ${stdenv.hostPlatform.system}");
+in
+stdenv.mkDerivation rec {
+  pname = "windscribe";
+  version = "2.23.12";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/Windscribe/Desktop-App/releases/download/v${version}/windscribe_${version}_${source.urlArch}.deb";
+    inherit (source) hash;
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    glib
+    brotli
+    libdrm
+    libxcb
+    libx11
+    libxcb-wm
+    libxcb-image
+    libxcb-keysyms
+    libxcb-render-util
+    libxcb-cursor
+    libxcb-util
+    libxkbcommon
+    wayland
+    libglvnd
+    harfbuzz
+    freetype
+    fontconfig
+    zstd
+    pcre2
+    libnl
+    libcap_ng
+    acl
+    stdenv.cc.cc.lib
+  ];
+
+  # Qt loads libdbus-1 via dlopen() - not detected by autoPatchelfHook
+  runtimeDependencies = [
+    (lib.getLib dbus)
+  ];
+
+  unpackPhase = ''
+    dpkg-deb -x $src .
+  '';
+
+  installPhase =
+    let
+      scriptPath = lib.makeBinPath [
+        iptables
+        iproute2
+        systemd
+        util-linux
+        kmod
+        gnused
+        gawk
+        gnugrep
+        coreutils
+        e2fsprogs
+        wireguard-tools
+      ];
+    in
+    ''
+      runHook preInstall
+
+      mkdir -p $out/opt
+      cp -r opt/windscribe $out/opt/
+
+      # Save original Go binaries BEFORE any patching. autoPatchelf corrupts
+      # them (segfault in ld-linux) - we restore the originals in postFixup.
+      mkdir -p $TMPDIR/go-originals
+      for bin in windscribewstunnel windscribeamneziawg windscribectrld; do
+        cp "opt/windscribe/$bin" "$TMPDIR/go-originals/" 2>/dev/null || true
+      done
+
+      # Inject PATH into helper scripts so they find iptables, ip, wg, etc.
+      for script in $out/opt/windscribe/scripts/*; do
+        if [ -f "$script" ] && head -1 "$script" | grep -q "^#!"; then
+          sed -i "2i export PATH=\"${scriptPath}:\$PATH\"" "$script"
+        fi
+      done
+
+      # Replace self-update script (calls apt/dnf/pacman which don't exist on NixOS)
+      cat > $out/opt/windscribe/scripts/install-update << 'EOF'
+      #!/bin/bash
+      echo "Windscribe updates on NixOS are managed through the windscribe-nix flake."
+      echo "Update the flake input and rebuild your system."
+      exit 0
+      EOF
+      chmod +x $out/opt/windscribe/scripts/install-update
+
+      # Desktop entry and icons
+      mkdir -p $out/share/applications
+      cp usr/share/applications/windscribe.desktop $out/share/applications/
+      substituteInPlace $out/share/applications/windscribe.desktop \
+        --replace-fail "/opt/windscribe/Windscribe" "windscribe"
+      cp -r usr/share/icons $out/share/
+
+      # Autostart entry (app checks /etc/windscribe/autostart/ for "Launch on Startup")
+      mkdir -p $out/etc/xdg/autostart
+      cp etc/windscribe/autostart/windscribe.desktop $out/etc/xdg/autostart/
+      substituteInPlace $out/etc/xdg/autostart/windscribe.desktop \
+        --replace-fail "/opt/windscribe/Windscribe" "windscribe"
+
+      # CLI and GUI wrappers
+      mkdir -p $out/bin
+      makeWrapper $out/opt/windscribe/Windscribe $out/bin/windscribe \
+        --prefix PATH : "${scriptPath}"
+      makeWrapper $out/opt/windscribe/windscribe-cli $out/bin/windscribe-cli \
+        --prefix PATH : "${scriptPath}"
+
+      runHook postInstall
+    '';
+
+  # Bundled libs (libwsnet, libcrypto, libssl) live in $out/opt/windscribe/lib
+  preFixup = ''
+    addAutoPatchelfSearchPath $out/opt/windscribe/lib
+
+    # Register a hook that runs AFTER autoPatchelf (which is also a
+    # postFixupHook). This restores the original Go binaries from the .deb
+    # that were saved during installPhase. autoPatchelf corrupts Go binaries
+    # (segfault in ld-linux), so we overwrite them with the unpatched originals.
+    restoreGoBinaries() {
+      for bin in "$TMPDIR/go-originals"/*; do
+        cp "$bin" "$out/opt/windscribe/$(basename "$bin")"
+      done
+    }
+    postFixupHooks+=(restoreGoBinaries)
+  '';
+
+  passthru.tests.windscribe = nixosTests.windscribe;
+
+  meta = with lib; {
+    description = "Windscribe VPN client";
+    homepage = "https://windscribe.com";
+    license = licenses.gpl2;
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    maintainers = with maintainers; [ syntheit ];
+    platforms = builtins.attrNames sources;
+    mainProgram = "windscribe";
+  };
+}
