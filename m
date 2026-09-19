From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nordvpn: add meshnet and fileshare support
Date: Sat, 19 Sep 2026 00:17:38 +0000
Message-ID: <564752.patch.b880b97d9a5a@nixpkgs.nixlore.dev>
In-Reply-To: <564752@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752/commits/b880b97d9a5a888747c9aca89c93379060cf6b41
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds meshnet (libtelio) and fileshare (libdrop) support, both fully
open-source/GPLv3 and gated behind upstream's own telio/drop/cdnrc Go
build tags (moose/quench stay out of scope, proprietary-only).

- nordvpnd gains a --hosts-readonly flag backed by a NoopHostsSetter
  (daemon/dns/hosts.go), so /etc/hosts is never written to. Peer hostnames
  can be mapped declaratively via networking.hosts instead (documented).
- builds and installs cmd/fileshare as nordfileshare; its and
  norduserd's unix sockets are chowned to the nordvpn group so
  processes running as a different user than nordvpnd (which runs
  unprivileged) can reach them.
- only start the norduserd user service for members of the configured
  group, since other users cannot assign their socket to that group.
- adds CAP_NET_RAW (libtelio needs it for ping) and nordlynx to
  networking.firewall.trustedInterfaces.
- sets the RemotePath ldflag to upstream's documented default
  (.env.sample: /apps/linux/config). Without it, remote-config
  downloads that gate meshnet/libtelio resolve to the wrong CDN path.
- run daemon/dns tests, including the read-only hosts setter, except
  nameserver discovery, which needs a gateway absent from the sandbox.
- expand nixosTests.nordvpn to check trusted interfaces, socket modes
  and groups, the expected fileshare exit code while meshnet is disabled,
  and skipped services for non-members across all user/group combinations.
- document meshnet support and its hostname limitation in the release notes.

Rebased onto master's merged nixos/nordvpn: make more secure and robust
(NixOS/nixpkgs#547437): reconciled the refactored nixosTests.nordvpn
UserGroupTestCase, the broader checkPhase daemon test coverage, and the
full systemd sandboxing directive set with this branch's meshnet-specific
additions on top.

Based on independent work by different-error, who could not push this
directly due to a disputed account suspension. Credited via Co-authored-by.

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
Assisted-by: OpenCode (GPT-6.1 Sol, openai/gpt-6.1-sol)
Assisted-by: Claude Code (Opus 5.5, claude-opus-5-5)
---
 nixos/modules/services/networking/nordvpn.md  |  24 ++-
 nixos/modules/services/networking/nordvpn.nix |  29 ++--
 nixos/tests/nordvpn.nix                       |  50 +++++-
 pkgs/by-name/no/nordvpn/cli.nix               |  98 +++++++----
 pkgs/by-name/no/nordvpn/hosts-readonly.patch  | 155 ++++++++++++++++++
 pkgs/by-name/no/nordvpn/package.nix           |   6 +-
 6 files changed, 311 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/no/nordvpn/hosts-readonly.patch

diff --git a/nixos/modules/services/networking/nordvpn.md b/nixos/modules/services/networking/nordvpn.md
index 2abea463e861..bc6482340f47 100644
--- a/nixos/modules/services/networking/nordvpn.md
+++ b/nixos/modules/services/networking/nordvpn.md
@@ -60,6 +60,26 @@ Additionally, if you prefer to use the friendly GUI,
 nordvpn-gui
 ```
 
+Meshnet and fileshare are supported:
+
+```bash
+nordvpn set meshnet on
+nordvpn mesh peer list
+```
+
+`nordvpnd` never writes to `/etc/hosts`, which NixOS manages declaratively,
+so peer hostnames (e.g. `some-peer.nord`) do not resolve out of the box.
+Map the peers you need via `networking.hosts`, using the IPs shown by
+`nordvpn mesh peer list`:
+
+```nix
+{
+  networking.hosts = {
+    "100.64.0.2" = [ "some-peer.nord" ];
+  };
+}
+```
+
 Some notes on where the NixOS nordvpn service differs from upstream:
 
 - `nordvpnd` runs as an unprivileged user
@@ -67,5 +87,5 @@ Some notes on where the NixOS nordvpn service differs from upstream:
 - `nordvpnd`'s systemd unit applies additional sandboxing,
 further minimizing its blast radius
 
-**Disclaimer:** NixOS currently does not support meshnet.
-Contributions welcome!
+**Disclaimer:** the closed-source nordwhisper protocol is not supported, as
+it requires NordVPN's proprietary `quench` library.
diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 493140829753..35c22b4225ee 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -27,10 +27,6 @@ let
             '';
           in
           extraPreBuild + (old.preBuild or "");
-
-        # postFixup wraps nordvpnd so that it can find binaries that it calls.
-        # here, instead, use systemd to update the path to those binaries.
-        postFixup = "";
       });
     in
     pkgs.symlinkJoin {
@@ -82,6 +78,17 @@ in
     # nordvpnd uses resolved to configure dns
     services.resolved.enable = true;
 
+    networking.firewall = {
+      # encrypted tunnels with the server and with other meshnet peers
+      # can trust those
+      trustedInterfaces = [ "nordlynx" ];
+    };
+
+    boot.kernelModules = [
+      "tun" # needed by openvpn
+      "wireguard" # needed by nordlynx
+    ];
+
     # policy that allows nordvpnd to configure dns
     security.polkit = {
       enable = true;
@@ -99,11 +106,6 @@ in
       nordvpn
     ];
 
-    boot.kernelModules = [
-      "tun" # needed by openvpn
-      "wireguard" # needed by nordlynx
-    ];
-
     systemd.services.nordvpnd = {
       after = [ "network-online.target" ];
       description = "NordVPN daemon.";
@@ -121,16 +123,19 @@ in
       );
       serviceConfig = {
         # nordvpnd needs CAP_NET_ADMIN to configure network interfaces.
+        # libtelio needs CAP_NET_RAW for ping.
         AmbientCapabilities = [
           "CAP_NET_ADMIN"
+          "CAP_NET_RAW"
         ];
         CapabilityBoundingSet = [
           "CAP_NET_ADMIN"
+          "CAP_NET_RAW"
         ];
         DeviceAllow = [
           "/dev/net/tun rw"
         ];
-        ExecStart = lib.getExe' nordvpn "nordvpnd";
+        ExecStart = "${lib.getExe' nordvpn "nordvpnd"} --hosts-readonly";
         Group = cfg.group;
         KillMode = "process";
         NoNewPrivileges = "yes";
@@ -176,15 +181,17 @@ in
     systemd.user.services.norduserd = {
       after = [ "network-online.target" ];
       description = "NordUserD Service";
+      unitConfig.ConditionGroup = cfg.group;
       serviceConfig = {
         ExecStart = lib.getExe' nordvpn "norduserd";
         NonBlocking = true;
         Restart = "on-failure";
         RestartSec = 5;
       };
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "graphical-session.target" ];
       wants = [ "network-online.target" ];
     };
+
   };
 
   meta = {
diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index 198ae2901218..1104da3a3760 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -5,6 +5,14 @@
   nodes =
     let
       commonConfig = user: {
+        # can inspect a native nftables ruleset
+        networking.nftables.enable = true;
+
+        users.users.mallory = {
+          isNormalUser = true;
+          linger = true;
+        };
+
         # norduserd reads DBUS_SESSION_BUS_ADDRESS which the
         # desktopManager sets on user session creation (i.e. login)
         services.xserver.enable = true;
@@ -99,7 +107,9 @@
         self.verify_nordvpn_user()
         self.verify_nordvpn_group()
         self.verify_services()
+        self.verify_nonmember_service()
         self.verify_polkit_rules()
+        self.verify_trusted_interfaces()
         self.verify_kernel_modules_loaded()
 
         # nordvpnd related tests
@@ -109,6 +119,10 @@
         self.verify_nordvpnd_runtime_directory()
         self.verify_nordvpnd_state_directory()
 
+        # norduserd/fileshare related tests
+        self.verify_norduserd_socket()
+        self.verify_fileshare_socket()
+
         self.machine.shutdown()
 
       def verify_nordvpn_user(self):
@@ -137,6 +151,14 @@
         expected = f'subject.isInGroup("{self.nordvpn_group}")'
         assert expected in rules, f"expected polkit rules to reference group {self.nordvpn_group}"
 
+      def verify_trusted_interfaces(self):
+        ruleset = self.machine.succeed("${lib.getExe pkgs.nftables} list ruleset")
+        trusted_line = next(
+          (line for line in ruleset.splitlines() if "trusted interfaces" in line), None
+        )
+        assert trusted_line is not None, "expected a trusted interfaces rule in the nftables ruleset"
+        assert "nordlynx" in trusted_line, f"expected nordlynx to be a trusted interface, got: {trusted_line}"
+
       def verify_kernel_modules_loaded(self):
         lines = self.machine.succeed("lsmod").splitlines()
         loaded = {line.split()[0] for line in lines[1:] if line.strip()}
@@ -160,11 +182,11 @@
             key, value = line.split(":")
             caps[key.strip()] = int(value.strip(), base=16)
 
-        # CAP_NET_ADMIN (bit 12)
-        expected = (1 << 12)
+        # CAP_NET_ADMIN (bit 12) and CAP_NET_RAW (bit 13)
+        expected = (1 << 12) | (1 << 13)
         for cap_set in ["CapAmb", "CapBnd", "CapEff", "CapPrm"]:
           assert caps[cap_set] == expected, (
-            f"expected {cap_set} to be exactly CAP_NET_ADMIN"
+            f"expected {cap_set} to be exactly CAP_NET_ADMIN|CAP_NET_RAW "
             f"({expected:#x}), got {caps[cap_set]:#x}"
           )
 
@@ -182,6 +204,28 @@
       def verify_nordvpnd_state_directory(self):
         self.__verify_group_and_permissions("/var/lib/nordvpn", perm="750")
 
+      def verify_nonmember_service(self):
+        uid = self.machine.succeed("id -u mallory").strip()
+        self.machine.wait_for_file(f"/run/user/{uid}/bus")
+        status, output = self.machine.systemctl("start norduserd.service", user="mallory")
+        assert status == 0, f"expected norduserd to be skipped for a non-member: {output}"
+        for prop, expected in [("ConditionResult", "no"), ("ActiveState", "inactive"), ("NRestarts", "0")]:
+          actual = self.machine.get_unit_property("norduserd.service", prop, user="mallory")
+          assert actual == expected, f"expected {prop}={expected} for a non-member, got {actual}"
+        self.machine.fail(f"test -e /tmp/{uid}-norduserd.sock")
+        self.machine.fail("sudo -u mallory nordvpn status")
+
+      def verify_norduserd_socket(self):
+        uid = self.machine.succeed(f"id -u {self.machine_user}").strip()
+        self.__verify_group_and_permissions(f"/tmp/{uid}-norduserd.sock", perm="660")
+
+      def verify_fileshare_socket(self):
+        # The socket is created before startup fails because meshnet is disabled.
+        status, output = self.machine.execute(f"sudo -u {self.machine_user} nordfileshare")
+        assert status == 4, f"expected CodeMeshnetNotEnabled (4), got {status}: {output}"
+        self.__verify_group_and_permissions("/tmp/fileshare.sock", perm="660")
+        self.machine.succeed("rm /tmp/fileshare.sock")
+
       def __verify_group_and_permissions(self, path, perm):
         # has the correct group
         actual_group, actual_perm = self.machine.succeed(
diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
index d389e283e6bf..9aa2737021c2 100644
--- a/pkgs/by-name/no/nordvpn/cli.nix
+++ b/pkgs/by-name/no/nordvpn/cli.nix
@@ -10,12 +10,15 @@
   fetchFromGitHub,
   iproute2,
   lib,
+  libdrop,
+  libtelio,
   libxslt,
   makeDesktopItem,
   makeWrapper,
   nftables,
   openvpn,
   procps,
+  sqlite,
   systemdMinimal,
   wireguard-tools,
 }:
@@ -51,13 +54,34 @@ buildGoModule (finalAttrs: {
 
   pname = "nordvpn-cli";
 
+  # adds a --hosts-readonly flag that makes nordvpn never touch /etc/hosts
+  patches = [ ./hosts-readonly.patch ];
+
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
   ];
 
+  buildInputs = [
+    libtelio
+    libdrop
+    sqlite
+  ];
+
   vendorHash = "sha256-vqNxPGcxGiEtBOGr+ZJHJNts/N4RMQzAL9DOjk13v/w=";
 
+  env = {
+    CGO_ENABLED = "1";
+    CGO_LDFLAGS = "-L${libtelio}/lib -ltelio -L${libdrop}/lib -lnorddrop";
+  };
+
+  # `moose` and `quench` are the remaining tags and are proprietary/internal only
+  tags = [
+    "telio"
+    "drop"
+    "cdnrc"
+  ];
+
   preBuild = ''
     # redirect AppDataPathStatic (/usr/lib/nordvpn) to $out/bin so that
     # NorduserdBinaryPath resolves to $out/bin/norduserd.
@@ -74,42 +98,35 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-X main.Environment=prod"
     "-X main.Version=${finalAttrs.version}"
+    # matches upstream's default from .env.sample
+    "-X main.RemotePath=/apps/linux/config"
   ];
 
   subPackages = [
     "cmd/cli"
     "cmd/daemon"
+    "cmd/fileshare"
     "cmd/norduser"
   ];
 
   checkPhase = ''
     runHook preCheck
 
-    go test ./cli/...
-    go test ./fileshare/...
-    go test ./norduser/...
+    export LD_LIBRARY_PATH=${
+      lib.makeLibraryPath [
+        libtelio
+        libdrop
+      ]
+    }''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
+
+    go test -tags "telio drop cdnrc" ./cli/...
+    go test -tags "telio drop cdnrc" ./fileshare/...
+    go test -tags "telio drop cdnrc" ./norduser/...
 
     # skip tests requiring network access, root/CAP_NET_ADMIN,
     # or network state the sandbox doesn't provide
-    # skip libtelio tests as the package lacks meshnet support
-    go test $(go list ./daemon/... | grep -v /daemon/vpn/nordlynx/libtelio) -skip \
-      'Test.*FileList_RealURL|'\
-      'TestAddAllowlistRules|'\
-      'TestAddDevice|'\
-      'TestConnectionInfo_TransferRatesShallBeProvidedOnlyForConnectedState|'\
-      'TestCustomTable|'\
-      'TestDiscoverNameserverIp|'\
-      'TestFwmarkRule|'\
-      'TestH1Transport_RoundTrip|'\
-      'TestMeshnetRuleset|'\
-      'TestMultiFwmarkRule|'\
-      'TestNetlinkManager_SetUnset|'\
-      'TestRouter_Add|'\
-      'TestSetMTU|'\
-      'TestSuppressRule|'\
-      'TestTransports|'\
-      'TestUpWGInterface|'\
-      'TestVPNRuleset'
+    skipPattern='Test.*FileList_RealURL|TestAddAllowlistRules|TestAddDevice|TestConnectionInfo_TransferRatesShallBeProvidedOnlyForConnectedState|TestCustomTable|TestDiscoverNameserverIp|TestFwmarkRule|TestH1Transport_RoundTrip|TestMeshnetRuleset|TestMultiFwmarkRule|TestNetlinkManager_SetUnset|TestRouter_Add|TestSetMTU|TestSuppressRule|TestTransports|TestUpWGInterface|TestVPNRuleset'
+    go test -tags "telio drop cdnrc" ./daemon/... -skip "$skipPattern"
 
     runHook postCheck
   '';
@@ -119,6 +136,7 @@ buildGoModule (finalAttrs: {
     BIN_DIR=$out/bin
     mv $BIN_DIR/cli $BIN_DIR/nordvpn
     mv $BIN_DIR/daemon $BIN_DIR/nordvpnd
+    mv $BIN_DIR/fileshare $BIN_DIR/nordfileshare
     mv $BIN_DIR/norduser $BIN_DIR/norduserd
 
     # nordvpn needs icons for the system tray and notifications
@@ -131,18 +149,34 @@ buildGoModule (finalAttrs: {
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/nordvpnd --prefix PATH : ${
-      lib.makeBinPath [
-        e2fsprogs
-        iproute2
-        libxslt # xsltproc: used to populate OpenVPN configuration files from templates
-        nftables
-        patchedOpenvpn
-        procps
-        systemdMinimal
-        wireguard-tools
+    # `patchelf --add-rpath` corrupts these Go binaries (DYNAMIC segment ends
+    # up inside a read-only LOAD segment, ld.so segfaults writing DT_DEBUG at
+    # startup) -- use a wrapper's LD_LIBRARY_PATH instead.
+    nordvpnLibraryPath=${
+      lib.makeLibraryPath [
+        libtelio
+        libdrop
       ]
     }
+
+    for f in $out/bin/{nordvpn,norduserd,nordfileshare}; do
+      wrapProgram $f --prefix LD_LIBRARY_PATH : "$nordvpnLibraryPath"
+    done
+
+    wrapProgram $out/bin/nordvpnd \
+      --prefix LD_LIBRARY_PATH : "$nordvpnLibraryPath" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          e2fsprogs
+          iproute2
+          libxslt # xsltproc: used to populate OpenVPN configuration files from templates
+          nftables
+          patchedOpenvpn
+          procps
+          systemdMinimal
+          wireguard-tools
+        ]
+      }
   '';
 
   desktopItems = [
diff --git a/pkgs/by-name/no/nordvpn/hosts-readonly.patch b/pkgs/by-name/no/nordvpn/hosts-readonly.patch
new file mode 100644
index 000000000000..6959365a4cc2
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/hosts-readonly.patch
@@ -0,0 +1,155 @@
+diff --git a/cmd/daemon/main.go b/cmd/daemon/main.go
+--- a/cmd/daemon/main.go
++++ b/cmd/daemon/main.go
+@@ -131,6 +131,7 @@
+ func main() {
+ 	appStartTime := time.Now()
+ 	ksMode := flag.Bool("killswitch-mode", false, "sets killswitch rules and stops")
++	hostsReadOnly := flag.Bool("hosts-readonly", false, "treat /etc/hosts as read-only")
+ 	flag.Parse()
+ 	if *ksMode {
+ 		log.Info("Daemon running in killswitch mode")
+@@ -321,7 +322,7 @@
+ 	gwret := netlinkrouter.Retriever{}
+ 
+ 	dnsSetter := dns.NewDNSServiceSetter(daemonEvents.Debugger.DebuggerEvents)
+-	dnsHostSetter := dns.NewHostsFileSetter(dns.HostsFilePath)
++	dnsHostSetter := dns.NewHostnameSetter(*hostsReadOnly, dns.HostsFilePath)
+ 
+ 	eventsDbPath := filepath.Join(internal.DatFilesPathCommon, "moose.db")
+ 	if err := assignMooseDBPermissions(eventsDbPath); err != nil {
+diff --git a/daemon/dns/hosts.go b/daemon/dns/hosts.go
+--- a/daemon/dns/hosts.go
++++ b/daemon/dns/hosts.go
+@@ -41,6 +41,22 @@
+ 	}
+ }
+ 
++// NoopHostsSetter is a HostnameSetter that never touches the filesystem.
++// Use it when /etc/hosts is managed externally (e.g. NixOS).
++type NoopHostsSetter struct{}
++
++func (NoopHostsSetter) SetHosts(Hosts) error { return nil }
++func (NoopHostsSetter) UnsetHosts() error    { return nil }
++
++// NewHostnameSetter picks the HostnameSetter implementation based on
++// hostsReadOnly: true means /etc/hosts is never modified.
++func NewHostnameSetter(hostsReadOnly bool, path string) HostnameSetter {
++	if hostsReadOnly {
++		return NoopHostsSetter{}
++	}
++	return NewHostsFileSetter(path)
++}
++
+ func (h Host) String() string {
+ 	return fmt.Sprintf("%s\t%s\t%s\t%s", h.IP, h.FQDN, strings.Join(h.DomainNames, "\t"), mark)
+ }
+diff --git a/daemon/dns/hosts_test.go b/daemon/dns/hosts_test.go
+--- a/daemon/dns/hosts_test.go
++++ b/daemon/dns/hosts_test.go
+@@ -4,6 +4,7 @@
+ 	"fmt"
+ 	"net/netip"
+ 	"os"
++	"path/filepath"
+ 	"testing"
+ 
+ 	"github.com/NordSecurity/nordvpn-linux/test/category"
+@@ -247,3 +248,36 @@
+ 		})
+ 	}
+ }
++
++func TestReadOnlyHostnameSetter(t *testing.T) {
++	category.Set(t, category.Unit)
++
++	filename := filepath.Join(t.TempDir(), "hosts")
++	original := "127.0.0.1\tlocalhost\n"
++	require.NoError(t, os.WriteFile(filename, []byte(original), 0644))
++	before, err := os.Stat(filename)
++	require.NoError(t, err)
++
++	setter := NewHostnameSetter(true, filename)
++	assert.NoError(t, setter.SetHosts(Hosts{{FQDN: "peer.nord"}}))
++	content, err := os.ReadFile(filename)
++	require.NoError(t, err)
++	assert.Equal(t, original, string(content))
++
++	assert.NoError(t, setter.UnsetHosts())
++
++	after, err := os.Stat(filename)
++	require.NoError(t, err)
++	content, err = os.ReadFile(filename)
++	require.NoError(t, err)
++
++	assert.Equal(t, original, string(content))         // bytes untouched
++	assert.Equal(t, before.ModTime(), after.ModTime()) // modification time unchanged
++}
++
++func TestNewHostnameSetter(t *testing.T) {
++	category.Set(t, category.Unit)
++
++	assert.IsType(t, NoopHostsSetter{}, NewHostnameSetter(true, HostsFilePath))
++	assert.IsType(t, &HostsFileSetter{}, NewHostnameSetter(false, HostsFilePath))
++}
+diff --git a/norduser/process/norduser_process_manager.go b/norduser/process/norduser_process_manager.go
+--- a/norduser/process/norduser_process_manager.go
++++ b/norduser/process/norduser_process_manager.go
+@@ -29,7 +29,7 @@
+ 	socket := internal.GetNorduserdSocket(uid)
+ 	if snapconf.IsUnderSnap() {
+ 		socket = internal.GetNorduserSocketSnap(uid)
+-	} else if _, err := os.Stat(socket); os.IsNotExist(err) {
++	} else if _, err := os.Stat(socket); os.IsNotExist(err) || os.IsPermission(err) {
+ 		socket = internal.GetNorduserSocketFork(uid)
+ 	}
+
+diff --git a/cmd/norduser/main.go b/cmd/norduser/main.go
+--- a/cmd/norduser/main.go
++++ b/cmd/norduser/main.go
+@@ -298,12 +298,19 @@
+ 	if err := os.Remove(connURL); err != nil && !errors.Is(err, os.ErrNotExist) {
+ 		log.Error("Failed to remove old socket file:", err)
+ 	}
+-	listenerFunction := internal.ManualListener(connURL, internal.PermUserRWX)
++	listenerFunction := internal.ManualListener(connURL, internal.PermUserRWGroupRW)
+ 
+ 	listener, err := listenerFunction()
+ 	if err != nil {
+ 		log.Fatalf("Error on listening to UNIX domain socket: %s", err)
+ 	}
++
++	if gid, err := internal.GetNordvpnGid(); err != nil {
++		log.Fatalf("Error looking up nordvpn group: %s", err)
++	} else if err := os.Chown(connURL, -1, gid); err != nil {
++		log.Fatalf("Error chowning unix socket: %s", err)
++	}
++
+ 	listener = netutil.LimitListener(listener, 100)
+ 
+ 	usr, err := user.Current()
+diff --git a/cmd/fileshare/main.go b/cmd/fileshare/main.go
+--- a/cmd/fileshare/main.go
++++ b/cmd/fileshare/main.go
+@@ -102,11 +102,20 @@
+ 		log.Warn("failed to remove old socket file:", err)
+ 	}
+ 
+-	listener, err := internal.ManualListener(internal.FileshareSocket, internal.PermUserRWX)()
++	listener, err := internal.ManualListener(internal.FileshareSocket, internal.PermUserRWGroupRW)()
+ 	if err != nil {
+ 		log.Error("failed to open unix socket:", err)
+ 		os.Exit(int(childprocess.CodeFailedToCreateUnixScoket))
+ 	}
++
++	if gid, err := internal.GetNordvpnGid(); err != nil {
++		log.Error("failed to look up nordvpn group:", err)
++		os.Exit(int(childprocess.CodeFailedToCreateUnixScoket))
++	} else if err := os.Chown(internal.FileshareSocket, -1, gid); err != nil {
++		log.Error("failed to chown unix socket:", err)
++		os.Exit(int(childprocess.CodeFailedToCreateUnixScoket))
++	}
++
+ 	limitedListener := netutil.LimitListener(listener, 100)
+ 
+ 	defer func() {
diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index da03258138e4..6a9391c62464 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -77,10 +77,10 @@ symlinkJoin {
     description = "NordVPN client and GUI for Linux";
     longDescription = ''
       NordVPN CLI and GUI applications for Linux.
-      This package currently does not support meshnet.
-      Additionally, if `networking.firewall.enable = true;`,
+      If `networking.firewall.enable = true;`,
       then also set `networking.firewall.checkReversePath = "loose";`.
-      The closed-source nordwhisper protocol is also not supported.
+      The closed-source nordwhisper protocol is not supported, as it
+      requires NordVPN's proprietary `quench` library.
     '';
   };
 }
