From: "Lilith Roth" <lilith@roth.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yrba: init at 2.4.0
Date: Fri, 08 May 2026 16:29:39 +0000
Message-ID: <518125.patch.a68970f7f4dd@nixpkgs.nixlore.dev>
In-Reply-To: <518125@nixpkgs.nixlore.dev>
References: <518125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518125/commits/a68970f7f4ddbe73c65f6a9388feab7caf7bcaae
X-GitHub-Login: lilith-roth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        |  7 +++
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/services/backup/yrba.nix | 82 ++++++++++++++++++++++++++
 pkgs/by-name/yr/yrba/package.nix       | 40 +++++++++++++
 4 files changed, 130 insertions(+)
 create mode 100644 nixos/modules/services/backup/yrba.nix
 create mode 100644 pkgs/by-name/yr/yrba/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e5c0746de42c..878ef67e0b68 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14975,6 +14975,13 @@
     github = "lilioid";
     githubId = 12398140;
   };
+  lilith-roth = {
+    name = "Lilith Roth";
+    email = "lilith@roth.systems";
+    matrix = "@lily_squeaks:matrix.roth.systems";
+    github = "lilith-roth";
+    githubId = 96540347;
+  };
   LilleAila = {
     name = "Olai";
     email = "olai@olai.dev";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c44ee5511b44..13c21b68092d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -468,6 +468,7 @@
   ./services/backup/syncoid.nix
   ./services/backup/tarsnap.nix
   ./services/backup/tsm.nix
+  ./services/backup/yrba.nix
   ./services/backup/zfs-replication.nix
   ./services/backup/znapzend.nix
   ./services/backup/zrepl.nix
diff --git a/nixos/modules/services/backup/yrba.nix b/nixos/modules/services/backup/yrba.nix
new file mode 100644
index 000000000000..a20abe76796f
--- /dev/null
+++ b/nixos/modules/services/backup/yrba.nix
@@ -0,0 +1,82 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.yrba;
+
+  settingsFormat = pkgs.formats.toml { };
+  configFile = settingsFormat.generate "yrba.toml" cfg.extraConfig;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    lilith-roth
+  ];
+
+  options.services.yrba = {
+    enable = lib.mkEnableOption "Incremental remote backups made easy!";
+
+    package = lib.mkPackageOption pkgs "yrba" { };
+
+    schedule = {
+      enable = lib.mkEnableOption "Periodic backups with YRBA";
+
+      dates = lib.mkOption {
+        type = lib.types.singleLineStr;
+        default = "weekly";
+        description = ''
+          How often backups are created and uploaded/copied. Passed to systemd.time
+
+          The format is described in
+          {manpage}`systemd.time(7)`.
+        '';
+      };
+    };
+
+    extraConfig = lib.mkOption {
+      default = { };
+      description = "Extra configuration options for telegraf";
+      type = settingsFormat.type;
+    };
+  };
+
+  config = {
+    assertions = [
+      {
+        assertion = cfg.schedule.enable -> cfg.enable;
+        message = "programs.yrba.schedule.enable requires programs.yrba.enable";
+      }
+    ];
+
+    environment = lib.mkIf cfg.enable {
+      systemPackages = [ cfg.package ];
+    };
+
+    systemd = {
+      services.yrba = {
+        description = "Automatic incremental remote backups using YRBA";
+        startAt = cfg.schedule.dates;
+        path = [ config.nix.package ];
+        wants = [ "network-online.target" "remote-fs.target" "nss-lookup.target" ];
+        after = [ "network-online.target" "remote-fs.target" "nss-lookup.target" ];
+        serviceConfig = {
+          Type = "oneshot";
+          ExecStart = "${lib.getExe cfg.package} -c /etc/yrba.toml";
+          ExecStartPre = (
+            pkgs.writeShellScript "pre-start" ''
+              umask 077
+              ${pkgs.envsubst}/bin/envsubst -i "${configFile}" > /etc/yrba.toml
+            ''
+          );
+        };
+      };
+      timers.yrba = {
+        timerConfig = {
+          Persistent = true;
+        };
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/yr/yrba/package.nix b/pkgs/by-name/yr/yrba/package.nix
new file mode 100644
index 000000000000..825c8d59b80a
--- /dev/null
+++ b/pkgs/by-name/yr/yrba/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  versionCheckHook,
+  pkg-config,
+  openssl,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "yrba";
+  version = "2.4.0";
+  src = fetchFromGitHub {
+      owner = "lilith-roth";
+      repo = "yrba";
+      tag = "v${version}";
+      hash = "sha256-yYPctHtAdRiSPJaYyZHcYTB76wpc2z7xBO5fCTRtBxs=";
+  };
+
+  cargoTestFlags = [
+    # Don't run integration tests, as they require other services to run which are configured in docker
+    "--bins"
+  ];
+  cargoHash = "sha256-/JG9X5nteBUXtngZSnbQ1v6HcuFceoBo7vG4UDbmz50=";
+  nativeBuildInputs = [
+      pkg-config
+  ];
+  buildInputs = [
+      openssl
+  ];
+  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
+  meta = {
+    description = "Incremental remote backups made easy!";
+    homepage = "https://github.com/lilith-roth/yrba";
+    changelog = "https://github.com/lilith-roth/yrba/releases/tag/v${version}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ lilith-roth ];
+    mainProgram = "yrba";
+  };
+}
