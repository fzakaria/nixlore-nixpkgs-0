From: "Max Koon" <22125083+k2on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feat: add zero-cache
Date: Fri, 15 Aug 2025 02:11:20 +0000
Message-ID: <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
In-Reply-To: <433873@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873/commits/23e807a074d65182cf83b0c6e803fdaecc76bb69
X-GitHub-Login: k2on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/databases/zero-cache.nix | 81 +++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 nixos/modules/services/databases/zero-cache.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8768117a12b6..4e311218e1f4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -537,6 +537,7 @@
   ./services/databases/tigerbeetle.nix
   ./services/databases/victorialogs.nix
   ./services/databases/victoriametrics.nix
+  ./services/databases/zero-cache.nix
   ./services/desktops/accountsservice.nix
   ./services/desktops/ayatana-indicators.nix
   ./services/desktops/bamf.nix
diff --git a/nixos/modules/services/databases/zero-cache.nix b/nixos/modules/services/databases/zero-cache.nix
new file mode 100644
index 000000000000..c0396f58fa0d
--- /dev/null
+++ b/nixos/modules/services/databases/zero-cache.nix
@@ -0,0 +1,81 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.zero-cache;
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    ;
+
+  litestream = pkgs.buildGoModule rec {
+    pname = "litestream-zero";
+    version = "0.3.13+z0.0.6";
+
+    src = pkgs.fetchFromGitHub {
+      owner = "rocicorp";
+      repo = "litestream";
+      rev = "zero@v0.0.6";
+      sha256 = "sha256-sBKmz2fBoYzYi1kUVeiugLBLPdqHc+fXCBkI8Cttakg=";
+    };
+
+    vendorHash = "sha256-PlfDJbhzbH/ZgtQ35KcB6HtPEDTDgss7Lv8BcKT/Dgg=";
+
+    ldflags = [
+      "-s"
+      "-w"
+      "-X main.Version=${version}"
+
+      # nix does not like to build with this
+      # "-extldflags '-static'"
+
+    ];
+
+    doCheck = false;
+
+    tags = [
+      "osusergo"
+      "netgo"
+      "sqlite_omit_load_extension"
+    ];
+
+    subPackages = [ "cmd/litestream" ];
+  };
+
+  zero-cache = pkgs.stdenv.mkDerivation rec {
+    name = "zero-cache";
+    src = pkgs.fetchFromGitHub {
+      owner = "rocicorp";
+      repo = "mono";
+      rev = "zero/v0.23.2025081401";
+      hash = "sha256-NQcG/vnfUmle/6eNXXmnMqzNvniK8R/mO5RYdMX9pnE=";
+    };
+
+  };
+
+in
+{
+  options = {
+    services.zero-cache = {
+      enable = mkEnableOption "Zero-cache, the server component of the Zero sync engine.";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.zero-cache = {
+      description = "Zero Cache";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart = "${zero-cache}/bin/zero-cache-wrapped";
+        RemainAfterExit = true;
+      };
+    };
+  };
+}
+
