From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warp-plus: drop
Date: Sun, 05 Jul 2026 15:11:25 +0000
Message-ID: <538698.patch.83f8878ab89c@nixpkgs.nixlore.dev>
In-Reply-To: <538698@nixpkgs.nixlore.dev>
References: <538698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538698/commits/83f8878ab89c3a791f0a29964f8fc7c6238823d5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/wa/warp-plus/fix-endpoints.patch | 95 -------------------
 pkgs/by-name/wa/warp-plus/package.nix         | 62 ------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 157 deletions(-)
 delete mode 100644 pkgs/by-name/wa/warp-plus/fix-endpoints.patch
 delete mode 100644 pkgs/by-name/wa/warp-plus/package.nix

diff --git a/pkgs/by-name/wa/warp-plus/fix-endpoints.patch b/pkgs/by-name/wa/warp-plus/fix-endpoints.patch
deleted file mode 100644
index 177509d38064..000000000000
--- a/pkgs/by-name/wa/warp-plus/fix-endpoints.patch
+++ /dev/null
@@ -1,95 +0,0 @@
-From b1bc81051810899189b071349443d82fdc1caebe Mon Sep 17 00:00:00 2001
-From: NImaism <nima.gholamyy@gmail.com>
-Date: Sat, 16 Aug 2025 22:20:15 +0330
-Subject: [PATCH] fix: warp endpoints issues
-
----
- app/app.go               | 18 ++++++++++++++----
- cmd/warp-plus/rootcmd.go | 10 ----------
- 2 files changed, 14 insertions(+), 14 deletions(-)
-
-diff --git a/app/app.go b/app/app.go
-index 770c58b536e11be3ebdb098c54cf74228139cb51..0197655d681539ed1dd1915ed65107cb7c007b17 100644
---- a/app/app.go
-+++ b/app/app.go
-@@ -56,6 +56,16 @@ func RunWarp(ctx context.Context, l *slog.Logger, opts WarpOptions) error {
- 		return errors.New("must provide country for psiphon")
- 	}
- 
-+	if opts.Endpoint == "" {
-+		ident, err := warp.LoadOrCreateIdentity(l, path.Join(opts.CacheDir, "primary"), opts.License)
-+		if err != nil {
-+			l.Error("failed to load or create primary warp identity")
-+			return err
-+		}
-+
-+		opts.Endpoint = ident.Config.Peers[0].Endpoint.V4[:len(ident.Config.Peers[0].Endpoint.V4)-2] + ":500"
-+	}
-+
- 	// Decide Working Scenario
- 	endpoints := []string{opts.Endpoint, opts.Endpoint}
- 
-@@ -96,7 +106,7 @@ func RunWarp(ctx context.Context, l *slog.Logger, opts WarpOptions) error {
- 	case opts.Gool:
- 		l.Info("running in warp-in-warp (gool) mode")
- 		// run warp in warp
--		warpErr = runWarpInWarp(ctx, l, opts, endpoints)
-+		warpErr = runWarpInWarp(ctx, l, opts, endpoints[0])
- 	default:
- 		l.Info("running in normal warp mode")
- 		// just run primary warp on bindAddress
-@@ -237,7 +247,7 @@ func runWarp(ctx context.Context, l *slog.Logger, opts WarpOptions, endpoint str
- 	return nil
- }
- 
--func runWarpInWarp(ctx context.Context, l *slog.Logger, opts WarpOptions, endpoints []string) error {
-+func runWarpInWarp(ctx context.Context, l *slog.Logger, opts WarpOptions, endpoint string) error {
- 	// make primary identity
- 	ident1, err := warp.LoadOrCreateIdentity(l, path.Join(opts.CacheDir, "primary"), opts.License)
- 	if err != nil {
-@@ -254,7 +264,7 @@ func runWarpInWarp(ctx context.Context, l *slog.Logger, opts WarpOptions, endpoi
- 
- 	// Enable trick and keepalive on all peers in config
- 	for i, peer := range conf.Peers {
--		peer.Endpoint = endpoints[0]
-+		peer.Endpoint = endpoint
- 		peer.Trick = true
- 		peer.KeepAlive = 5
- 
-@@ -297,7 +307,7 @@ func runWarpInWarp(ctx context.Context, l *slog.Logger, opts WarpOptions, endpoi
- 	}
- 
- 	// Create a UDP port forward between localhost and the remote endpoint
--	addr, err := wiresocks.NewVtunUDPForwarder(ctx, netip.MustParseAddrPort("127.0.0.1:0"), endpoints[0], tnet1, singleMTU)
-+	addr, err := wiresocks.NewVtunUDPForwarder(ctx, netip.MustParseAddrPort("127.0.0.1:0"), endpoint, tnet1, singleMTU)
- 	if err != nil {
- 		return err
- 	}
-diff --git a/cmd/warp-plus/rootcmd.go b/cmd/warp-plus/rootcmd.go
-index 87642c3708d5084d89771808c0ff7e96f6da1014..87eec817a35390cae4b66ad51fd152fce55670f6 100644
---- a/cmd/warp-plus/rootcmd.go
-+++ b/cmd/warp-plus/rootcmd.go
-@@ -13,7 +13,6 @@ import (
- 	"github.com/adrg/xdg"
- 	"github.com/bepass-org/warp-plus/app"
- 	p "github.com/bepass-org/warp-plus/psiphon"
--	"github.com/bepass-org/warp-plus/warp"
- 	"github.com/bepass-org/warp-plus/wiresocks"
- 	"github.com/peterbourgon/ff/v4"
- 	"github.com/peterbourgon/ff/v4/ffval"
-@@ -205,15 +204,6 @@ func (c *rootConfig) exec(ctx context.Context, args []string) error {
- 		opts.Scan = &wiresocks.ScanOptions{V4: c.v4, V6: c.v6, MaxRTT: c.rtt}
- 	}
- 
--	// If the endpoint is not set, choose a random warp endpoint
--	if opts.Endpoint == "" {
--		addrPort, err := warp.RandomWarpEndpoint(c.v4, c.v6)
--		if err != nil {
--			fatal(l, err)
--		}
--		opts.Endpoint = addrPort.String()
--	}
--
- 	go func() {
- 		if err := app.RunWarp(ctx, l, opts); err != nil {
- 			fatal(l, err)
diff --git a/pkgs/by-name/wa/warp-plus/package.nix b/pkgs/by-name/wa/warp-plus/package.nix
deleted file mode 100644
index bff8e800cbc8..000000000000
--- a/pkgs/by-name/wa/warp-plus/package.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-
-  nix-update-script,
-  versionCheckHook,
-}:
-
-# fails with go 1.25, downgrade to 1.24
-# error tls.ConnectionState: struct field count mismatch: 17 vs 16
-buildGoModule (finalAttrs: {
-  pname = "warp-plus";
-  version = "1.2.6-unstable-2025-11-17";
-
-  src = fetchFromGitHub {
-    owner = "bepass-org";
-    repo = "warp-plus";
-    rev = "f70ea7e4f193717c73f9a4357cbc98d6944b36bb";
-    hash = "sha256-5H0iF+dc+3qQrFCPiaBxHMSoHsmciKvwX1SJX7TMjeE=";
-  };
-
-  vendorHash = "sha256-FqyNjnCoeOCraVv9WhQIw+PxrJVfOu2dAnINi++nsW4=";
-
-  ldflags = [
-    "-s"
-    "-X main.version=${finalAttrs.version}"
-  ];
-
-  patches = [
-    # https://github.com/bepass-org/warp-plus/pull/291
-    ./fix-endpoints.patch
-  ];
-
-  checkFlags =
-    let
-      # Skip tests that require network access
-      skippedTests = [
-        "TestStdNetBindReceiveFuncAfterClose"
-        "TestConcurrencySafety"
-        "TestNoiseHandshake"
-        "TestTwoDevicePing"
-      ];
-    in
-    [ "-skip=^${builtins.concatStringsSep "$|^" skippedTests}$" ];
-
-  nativeCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
-  doInstallCheck = true;
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
-  meta = {
-    changelog = "https://github.com/bepass-org/warp-plus/releases";
-    description = "Warp + Psiphon, an anti censorship utility for Iran";
-    homepage = "https://github.com/bepass-org/warp-plus";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ phanirithvij ];
-    mainProgram = "warp-plus";
-    broken = true;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 05a043d8e174..df9b264cadd2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2347,6 +2347,7 @@ mapAliases {
   wakatime = throw "'wakatime' has been renamed to/replaced by 'wakatime-cli'"; # Converted to throw 2025-10-27
   wapp = throw "'wapp' has been renamed to/replaced by 'tclPackages.wapp'"; # Converted to throw 2025-10-27
   warmux = throw "'warmux' has been removed as it is unmaintained and broken"; # Added 2025-11-03
+  warp-plus = throw "'warp-plus' has been removed as it is unmaintained and broken"; # Added 2026-07-05
   warsow = throw "'warsow' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
   warsow-engine = throw "'warsow-engine' has been removed as it is unmaintained and is broken"; # Added 2025-10-09
   wasistlos = throw "'wasistlos' has been removed because it was unmaintained and archived upstream. Consider using 'karere' instead"; # Added 2026-04-13
