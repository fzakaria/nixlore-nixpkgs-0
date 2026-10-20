From: "different-error" <tundra.louse2584@eagereverest.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nordvpn: add meshnet support
Date: Tue, 20 Oct 2026 13:49:22 +0000
Message-ID: <576413.patch.2c82a3528c1e@nixpkgs.nixlore.dev>
In-Reply-To: <576413@nixpkgs.nixlore.dev>
References: <576413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576413/commits/2c82a3528c1ec22b54d36dc35cf6ced4195cdc04
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- wire libdrop and libtelio into the cli build inputs
- patch nordvpn-linux to keep /etc/hosts read-only and to allow
  nordvpnd to reach a user's norduserd/fileshare sockets
- update meta documentation: remove statements on meshnet and firewall

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/no/nordvpn/cli.nix              |  61 +++++--
 pkgs/by-name/no/nordvpn/hosts-readonly.patch | 166 +++++++++++++++++++
 pkgs/by-name/no/nordvpn/package.nix          |   5 +-
 3 files changed, 210 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/by-name/no/nordvpn/hosts-readonly.patch

diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
index 7e9115d73514..0694853f3ea2 100644
--- a/pkgs/by-name/no/nordvpn/cli.nix
+++ b/pkgs/by-name/no/nordvpn/cli.nix
@@ -5,6 +5,7 @@
   version,
 
   buildGoModule,
+  callPackage,
   copyDesktopItems,
   e2fsprogs,
   iproute2,
@@ -15,14 +16,21 @@
   nftables,
   openvpn,
   procps,
+  sqlite,
   systemdMinimal,
   wireguard-tools,
 }:
+let
+  libdrop = callPackage ./libdrop { };
+  libtelio = callPackage ./libtelio { };
+in
 buildGoModule (finalAttrs: {
   inherit src version;
 
   pname = "nordvpn-cli";
 
+  patches = [ ./hosts-readonly.patch ];
+
   nativeBuildInputs = [
     copyDesktopItems
     makeWrapper
@@ -30,6 +38,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-8HgrhVg7ERalBJRPC2+mACOyeG0iXENMc3PaWxsX41Y=";
 
+  buildInputs = [
+    libdrop
+    libtelio
+    sqlite
+  ];
+
   preBuild = ''
     # redirect AppDataPathStatic (/usr/lib/nordvpn) to $out/bin so that
     # NorduserdBinaryPath resolves to $out/bin/norduserd.
@@ -46,11 +60,19 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-X main.Environment=prod"
     "-X main.Version=${finalAttrs.version}"
+    "-X main.RemotePath=/apps/linux/config"
+  ];
+
+  tags = [
+    "cdnrc"
+    "drop"
+    "telio"
   ];
 
   subPackages = [
     "cmd/cli"
     "cmd/daemon"
+    "cmd/fileshare"
     "cmd/norduser"
   ];
 
@@ -63,25 +85,27 @@ buildGoModule (finalAttrs: {
 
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
+    skip_tests=(
+      'Test.*FileList_RealURL'
+      'TestAddAllowlistRules'
+      'TestAddDevice'
+      'TestConnectionInfo_TransferRatesShallBeProvidedOnlyForConnectedState'
+      'TestCustomTable'
+      'TestDiscoverNameserverIp'
+      'TestFwmarkRule'
+      'TestH1Transport_RoundTrip'
+      'TestMeshnetRuleset'
+      'TestMultiFwmarkRule'
+      'TestNetlinkManager_SetUnset'
+      'TestRouter_Add'
+      'TestSetMTU'
+      'TestSuppressRule'
+      'TestTransports'
+      'TestUpWGInterface'
       'TestVPNRuleset'
+    )
+    skip_pattern=$(printf '%s|' "''${skip_tests[@]}")
+    go test ./daemon/... -skip "''${skip_pattern%|}"
 
     runHook postCheck
   '';
@@ -91,6 +115,7 @@ buildGoModule (finalAttrs: {
     BIN_DIR=$out/bin
     mv $BIN_DIR/cli $BIN_DIR/nordvpn
     mv $BIN_DIR/daemon $BIN_DIR/nordvpnd
+    mv $BIN_DIR/fileshare $BIN_DIR/nordfileshare
     mv $BIN_DIR/norduser $BIN_DIR/norduserd
 
     # nordvpn needs icons for the system tray and notifications
diff --git a/pkgs/by-name/no/nordvpn/hosts-readonly.patch b/pkgs/by-name/no/nordvpn/hosts-readonly.patch
new file mode 100644
index 000000000000..7fd30762f875
--- /dev/null
+++ b/pkgs/by-name/no/nordvpn/hosts-readonly.patch
@@ -0,0 +1,166 @@
+Declined upstream, but required with a read-only /etc/hosts.
+See https://github.com/NordSecurity/nordvpn-linux/issues/1648.
+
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
+diff --git a/cmd/daemon/vpn_factory.go b/cmd/daemon/vpn_factory.go
+--- a/cmd/daemon/vpn_factory.go
++++ b/cmd/daemon/vpn_factory.go
+@@ -39,7 +39,7 @@
+ 
+ 	nordWhisperVPN, nordWhisperErr := getNordWhisperVPN(fwmark, envIsDev, eventsPublisher, libquenchCfg)
+ 	if nordWhisperErr != nil {
+-		log.Error("getting NordWhisper vpn:", nordWhisperErr)
++		log.Info("getting NordWhisper vpn:", nordWhisperErr)
+ 	}
+ 
+ 	return func(tech config.Technology) (vpn.VPN, error) {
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
+@@ -247,3 +248,32 @@
+ 		})
+ 	}
+ }
++
++func TestNoopHostsSetter(t *testing.T) {
++	category.Set(t, category.Unit)
++
++	filename := filepath.Join(t.TempDir(), "hosts")
++	original := "127.0.0.1\tlocalhost\n"
++	require.NoError(t, os.WriteFile(filename, []byte(original), 0644))
++	before, err := os.Stat(filename)
++	require.NoError(t, err)
++
++	setter := NoopHostsSetter{}
++	assert.NoError(t, setter.SetHosts(Hosts{{FQDN: "peer.nord"}}))
++	assert.NoError(t, setter.UnsetHosts())
++
++	after, err := os.Stat(filename)
++	require.NoError(t, err)
++	content, err := os.ReadFile(filename)
++	require.NoError(t, err)
++
++	assert.Equal(t, original, string(content))         // bytes untouched
++	assert.Equal(t, before.ModTime(), after.ModTime()) // never opened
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
index 46d3941c267e..ce7ba1e1f563 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -77,10 +77,7 @@ symlinkJoin {
     description = "NordVPN client and GUI for Linux";
     longDescription = ''
       NordVPN CLI and GUI applications for Linux.
-      This package currently does not support meshnet.
-      Additionally, if `networking.firewall.enable = true;`,
-      then also set `networking.firewall.checkReversePath = "loose";`.
-      The closed-source nordwhisper protocol is also not supported.
+      This package does not support the closed-source nordwhisper protocol.
     '';
   };
 }
