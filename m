From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/bifroest: init
Date: Mon, 09 Nov 2026 16:52:06 +0000
Message-ID: <585575.patch.a54c6ff7320c@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/a54c6ff7320ce8041808950f5bfad6991865bd5c
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/networking/bifroest.nix  | 45 +++++++++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 nixos/modules/services/networking/bifroest.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3f48d6958826..520725a988b4 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -89,6 +89,8 @@
 
 - [tranquil](https://tangled.org/tranquil.farm/tranquil-pds) is an ATProto PDS (personal data server) implementation in Rust. A featureful, spec conscious and community driven alternative to the Bluesky reference implementation PDS. Available as [services.tranquil-pds](#opt-services.tranquil-pds.enable).
 
+- [Bifröst](https://bifroest.engity.org/), highly customizable SSH server with several ways to authorize a user and where and how to execute its session. Available as [services.bifroest](#opt-services.bifroest.enable).
+
 - [Zerobyte](https://github.com/nicotsx/zerobyte), backup automation for self-hosters built on top of restic, with a web interface to schedule, manage and monitor encrypted backups. Available as [services.zerobyte](#opt-services.zerobyte.enable).
 
 - [Cardwire](https://github.com/OpenGamingCollective/cardwire), a GPU manager for Linux that uses eBPF+LSM hooks to control GPUs. Available as [services.cardwired](#opt-services.cardwired.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..fc2e666a41fb 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1204,6 +1204,7 @@
   ./services/networking/babeld.nix
   ./services/networking/bee.nix
   ./services/networking/biboumi.nix
+  ./services/networking/bifroest.nix
   ./services/networking/bind.nix
   ./services/networking/bird-lg.nix
   ./services/networking/bird.nix
diff --git a/nixos/modules/services/networking/bifroest.nix b/nixos/modules/services/networking/bifroest.nix
new file mode 100644
index 000000000000..bdce6005b731
--- /dev/null
+++ b/nixos/modules/services/networking/bifroest.nix
@@ -0,0 +1,45 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mkEnableOption
+    mkIf
+    mkOption
+    mkPackageOption
+    ;
+
+  cfg = config.services.bifroest;
+  settingsFormat = pkgs.formats.yaml { };
+in
+{
+  options.services.bifroest = {
+    enable = mkEnableOption "Engity's Bifröst, a feature-rich SSH server capable of authenticating users via Oauth2 Device Authorization Grant";
+    pakckage = mkPackageOption pkgs "bifroest" { };
+    settings = mkOption {
+      inherit (settingsFormat) type;
+      description = "Structured settings for Bifröst. Please see the [configuration reference](https://bifroest.engity.org/reference/configuration/) upstream.";
+      default = { };
+    };
+  };
+  config = mkIf cfg.enable {
+    systemd.services.bifroest = {
+      wants = [ "network.target" ];
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      unitConfig = {
+        Description = "Bifröst Server";
+        Documentation = "https://bifroest.engity.org";
+      };
+      serviceConfig = {
+        ExecStart = "${getExe cfg.package} run --configuration=${settingsFormat.generate "bifroest.yaml" cfg.settings}";
+        Restart = "always";
+        Type = "simple";
+      };
+    };
+  };
+}
