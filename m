From: "Wolfgang" <mail@weirdrescue.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kosync-dotnet: init at 1.6.0
Date: Fri, 25 Sep 2026 10:43:38 +0000
Message-ID: <566804.patch.98cafebc2b0a@nixpkgs.nixlore.dev>
In-Reply-To: <566804@nixpkgs.nixlore.dev>
References: <566804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566804/commits/98cafebc2b0a11a8bd7acacf8b94afe37ddae919
X-GitHub-Login: notthebee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/kosync-dotnet.nix       | 192 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/kosync-dotnet.nix        |  85 ++++++++
 pkgs/by-name/ko/kosync-dotnet/deps.json       |   7 +
 pkgs/by-name/ko/kosync-dotnet/package.nix     |  50 +++++
 7 files changed, 338 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/kosync-dotnet.nix
 create mode 100644 nixos/tests/web-apps/kosync-dotnet.nix
 create mode 100644 pkgs/by-name/ko/kosync-dotnet/deps.json
 create mode 100644 pkgs/by-name/ko/kosync-dotnet/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 35cd86eba702..f868baa186a5 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -138,6 +138,8 @@
 
 - [Netbird Relay](https://netbird.io/), a module to relay traffic when a point-to-point connection is not possible.
 
+- [kosync-dotnet](https://github.com/jberlyn/kosync-dotnet), a self-hostable implementation of the KOReader sync server. Available as [services.kosync-dotnet](#opt-services.kosync-dotnet.enable).
+
 ## Backward Incompatibilities {#sec-release-26.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..b4951e80852f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1762,6 +1762,7 @@
   ./services/web-apps/kimai.nix
   ./services/web-apps/koito.nix
   ./services/web-apps/komga.nix
+  ./services/web-apps/kosync-dotnet.nix
   ./services/web-apps/lanraragi.nix
   ./services/web-apps/lasuite-docs.nix
   ./services/web-apps/lasuite-drive.nix
diff --git a/nixos/modules/services/web-apps/kosync-dotnet.nix b/nixos/modules/services/web-apps/kosync-dotnet.nix
new file mode 100644
index 000000000000..a1facfeed0b1
--- /dev/null
+++ b/nixos/modules/services/web-apps/kosync-dotnet.nix
@@ -0,0 +1,192 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.kosync-dotnet;
+
+  # The database path is hardcoded relative to the working directory as
+  # `data/Kosync.db`, so the service is run from its state directory.
+  stateDir = "/var/lib/kosync-dotnet";
+
+  startScript = pkgs.writeShellScript "kosync-dotnet-start" ''
+    ${lib.optionalString (cfg.adminPasswordFile != null) ''
+      ADMIN_PASSWORD="$(< "$CREDENTIALS_DIRECTORY/admin-password")"
+      export ADMIN_PASSWORD
+    ''}
+    exec ${lib.getExe cfg.package}
+  '';
+in
+{
+  options.services.kosync-dotnet = {
+    enable = lib.mkEnableOption "kosync-dotnet, a self-hostable KOReader sync server";
+
+    package = lib.mkPackageOption pkgs "kosync-dotnet" { };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = ''
+        Port on which kosync-dotnet listens for HTTP requests.
+
+        The server speaks plain HTTP only; put it behind a reverse proxy to
+        terminate TLS.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open {option}`services.kosync-dotnet.port` in the firewall.
+      '';
+    };
+
+    adminPasswordFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/kosync-admin-password";
+      description = ''
+        Path to a file containing the password of the `admin` account, which
+        is required by the management API.
+
+        The password is re-applied from this file on every start, so changing
+        it through the management API will not persist across restarts.
+
+        If left at `null`, upstream's default password `admin` is used, which
+        is unsafe for any server reachable from a network.
+      '';
+    };
+
+    registrationDisabled = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to refuse new user registrations. Recommended for publicly
+        reachable servers; the management API can still create users.
+      '';
+    };
+
+    trustedProxies = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "127.0.0.1"
+        "::1"
+        "10.0.0.0/24"
+      ];
+      description = ''
+        Addresses or CIDR subnets of reverse proxies whose `X-Forwarded-For`
+        header is trusted to carry the real client address for logging.
+
+        Requests that do not arrive through one of these are logged with the
+        connecting address instead, marked with an asterisk.
+      '';
+    };
+
+    singleLineLogging = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to emit each log entry on a single line, which reads better in
+        the journal than the multi-line ASP.NET Core default.
+      '';
+    };
+
+    environmentFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/kosync-dotnet.env";
+      description = ''
+        Path to an environment file, in the format understood by systemd's
+        {manpage}`systemd.exec(5)` `EnvironmentFile`, passed to the service.
+
+        Useful for settings that should be kept out of the world-readable Nix
+        store.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    warnings = lib.optional (cfg.adminPasswordFile == null) ''
+      services.kosync-dotnet.adminPasswordFile is not set, so the admin account
+      uses the default password `admin`. Set it to a file containing a strong
+      password before exposing this server to a network.
+    '';
+
+    systemd.services.kosync-dotnet = {
+      description = "kosync-dotnet KOReader sync server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        ASPNETCORE_HTTP_PORTS = toString cfg.port;
+        DOTNET_EnableDiagnostics = "0";
+      }
+      // lib.optionalAttrs cfg.registrationDisabled {
+        REGISTRATION_DISABLED = "true";
+      }
+      // lib.optionalAttrs cfg.singleLineLogging {
+        SINGLE_LINE_LOGGING = "true";
+      }
+      // lib.optionalAttrs (cfg.trustedProxies != [ ]) {
+        TRUSTED_PROXIES = lib.concatStringsSep "," cfg.trustedProxies;
+      };
+
+      serviceConfig = {
+        ExecStart = startScript;
+        EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
+        LoadCredential = lib.optional (
+          cfg.adminPasswordFile != null
+        ) "admin-password:${cfg.adminPasswordFile}";
+
+        DynamicUser = true;
+        StateDirectory = "kosync-dotnet";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = stateDir;
+        Restart = "on-failure";
+
+        AmbientCapabilities = lib.optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = if cfg.port < 1024 then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
+
+        DevicePolicy = "closed";
+        LockPersonality = true;
+        # The .NET runtime JIT needs writable-executable mappings.
+        MemoryDenyWriteExecute = false;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateMounts = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        UMask = "0077";
+      };
+    };
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ notthebee ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..dae0f47b9f78 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1007,6 +1007,7 @@ in
   koito = runTest ./web-apps/koito.nix;
   komga = runTest ./komga.nix;
   komodo-periphery = runTest ./komodo-periphery.nix;
+  kosync-dotnet = runTest ./web-apps/kosync-dotnet.nix;
   krb5 = discoverTests (import ./krb5);
   krill = runTest ./krill.nix;
   ksm = runTest ./ksm.nix;
diff --git a/nixos/tests/web-apps/kosync-dotnet.nix b/nixos/tests/web-apps/kosync-dotnet.nix
new file mode 100644
index 000000000000..4ae23643fade
--- /dev/null
+++ b/nixos/tests/web-apps/kosync-dotnet.nix
@@ -0,0 +1,85 @@
+{ lib, ... }:
+let
+  port = 8081;
+  adminPassword = "hunter2";
+  # kosync-dotnet authenticates with the MD5 hex digest of the password,
+  # a constraint inherited from KOReader's sync plugin.
+  adminKey = "2ab96390c7dbe3439de74d0c9b0b1767";
+  documentHash = "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa";
+in
+{
+  name = "kosync-dotnet";
+
+  meta.maintainers = with lib.maintainers; [ notthebee ];
+
+  nodes.machine = {
+    services.kosync-dotnet = {
+      enable = true;
+      inherit port;
+      adminPasswordFile = builtins.toFile "kosync-admin-password" adminPassword;
+    };
+  };
+
+  testScript = ''
+    import json
+
+    base = "http://localhost:${toString port}"
+
+    def request(args, expected_status=200):
+        status, body = machine.succeed(
+            f"curl --silent --show-error --write-out '\\n%{{http_code}}' {args}"
+        ).rsplit("\n", 1)[::-1]
+        assert status == str(expected_status), \
+            f"expected HTTP {expected_status}, got {status}: {body}"
+        return body
+
+    machine.wait_for_unit("kosync-dotnet.service")
+    machine.wait_for_open_port(${toString port})
+
+    with subtest("server reports healthy"):
+        assert json.loads(request(f"{base}/healthcheck"))["state"] == "OK"
+
+    with subtest("admin password is taken from adminPasswordFile"):
+        users = json.loads(request(
+            f"-H 'x-auth-user: admin' -H 'x-auth-key: ${adminKey}' {base}/manage/users"
+        ))
+        assert any(u["username"] == "admin" for u in users), users
+
+    with subtest("a user can register and authenticate"):
+        request(
+            f"-X POST -H 'Content-Type: application/json'"
+            f" -d '{{\"username\":\"reader\",\"password\":\"secret\"}}' {base}/users/create",
+            expected_status=201,
+        )
+        auth = json.loads(request(
+            f"-H 'x-auth-user: reader' -H 'x-auth-key: secret' {base}/users/auth"
+        ))
+        assert auth["username"] == "reader", auth
+
+    with subtest("reading progress round-trips"):
+        request(
+            f"-X PUT -H 'Content-Type: application/json'"
+            f" -H 'x-auth-user: reader' -H 'x-auth-key: secret'"
+            f" -d '{{\"document\":\"${documentHash}\",\"progress\":\"/body/DocFragment[3]\","
+            f"\"percentage\":0.42,\"device\":\"kobo\",\"device_id\":\"1234\"}}'"
+            f" {base}/syncs/progress"
+        )
+        progress = json.loads(request(
+            f"-H 'x-auth-user: reader' -H 'x-auth-key: secret'"
+            f" {base}/syncs/progress/${documentHash}"
+        ))
+        assert progress["progress"] == "/body/DocFragment[3]", progress
+        assert progress["device"] == "kobo", progress
+        assert progress["device_id"] == "1234", progress
+
+    with subtest("progress survives a restart"):
+        machine.succeed("test -f /var/lib/kosync-dotnet/data/Kosync.db")
+        machine.systemctl("restart kosync-dotnet.service")
+        machine.wait_for_open_port(${toString port})
+        progress = json.loads(request(
+            f"-H 'x-auth-user: reader' -H 'x-auth-key: secret'"
+            f" {base}/syncs/progress/${documentHash}"
+        ))
+        assert progress["device"] == "kobo", progress
+  '';
+}
diff --git a/pkgs/by-name/ko/kosync-dotnet/deps.json b/pkgs/by-name/ko/kosync-dotnet/deps.json
new file mode 100644
index 000000000000..db77ad1633c7
--- /dev/null
+++ b/pkgs/by-name/ko/kosync-dotnet/deps.json
@@ -0,0 +1,7 @@
+[
+  {
+    "pname": "LiteDB",
+    "version": "5.0.21",
+    "hash": "sha256-k4pPX51qKDg96Mz8vbiJfnhDI5khUjLPONvxR+A+wWc="
+  }
+]
diff --git a/pkgs/by-name/ko/kosync-dotnet/package.nix b/pkgs/by-name/ko/kosync-dotnet/package.nix
new file mode 100644
index 000000000000..fc22e7d3f652
--- /dev/null
+++ b/pkgs/by-name/ko/kosync-dotnet/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildDotnetModule,
+  dotnetCorePackages,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+}:
+
+buildDotnetModule (finalAttrs: {
+  pname = "kosync-dotnet";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "jberlyn";
+    repo = "kosync-dotnet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-FmjUmY2UDWrjc2npcEdrWzVLfICPa6kpNGEcAkqlP4o=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  projectFile = "Kosync.csproj";
+  nugetDeps = ./deps.json;
+
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.aspnetcore_10_0;
+
+  executables = [ "Kosync" ];
+
+  postFixup = ''
+    mv $out/bin/Kosync $out/bin/kosync-dotnet
+  '';
+
+  passthru = {
+    tests = { inherit (nixosTests) kosync-dotnet; };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Self-hostable implementation of the KOReader sync server";
+    homepage = "https://github.com/jberlyn/kosync-dotnet";
+    changelog = "https://github.com/jberlyn/kosync-dotnet/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "kosync-dotnet";
+    maintainers = with lib.maintainers; [ notthebee ];
+    platforms = lib.platforms.unix;
+  };
+})
