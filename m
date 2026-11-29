From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/rpcs3: init module
Date: Sun, 29 Nov 2026 15:57:48 +0000
Message-ID: <595098.patch.61ccdb9f8dc3@nixpkgs.nixlore.dev>
In-Reply-To: <595098@nixpkgs.nixlore.dev>
References: <595098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595098/commits/61ccdb9f8dc3c2bb8a7c6f506931ada412f146a1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/rpcs3.nix              | 44 +++++++++++++++++++
 3 files changed, 47 insertions(+)
 create mode 100644 nixos/modules/programs/rpcs3.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 805eb4ed11e9..f5dfe90c7fbb 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
+
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a1b6b75b83c3..f94da27e010a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -325,6 +325,7 @@
   ./programs/quark-goldleaf.nix
   ./programs/renderdoc.nix
   ./programs/rog-control-center.nix
+  ./programs/rpcs3.nix
   ./programs/rush.nix
   ./programs/rust-motd.nix
   ./programs/ryzen-monitor-ng.nix
diff --git a/nixos/modules/programs/rpcs3.nix b/nixos/modules/programs/rpcs3.nix
new file mode 100644
index 000000000000..03e4894c2d04
--- /dev/null
+++ b/nixos/modules/programs/rpcs3.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.rpcs3;
+in
+{
+  options.programs.rpcs3 = {
+    enable = lib.mkEnableOption "RPCS3, a PlayStation 3 emulator and debugger";
+
+    package = lib.mkPackageOption pkgs "rpcs3" { };
+
+    memlockLimit = lib.mkOption {
+      type = with lib.types; nullOr (either ints.positive (enum [ "unlimited" ]));
+      # RPCS3 sets RLIMIT_MEMLOCK to 2 GiB on startup.
+      default = 2097152;
+      example = "unlimited";
+      description = ''
+        Hard limit, in KiB, on the amount of memory a user may lock
+        (`RLIMIT_MEMLOCK`). RPCS3 raises its own soft limit to 2 GiB on startup,
+        which fails if the hard limit is lower. The default is exactly 2 GiB.
+
+        Set to `null` to leave {option}`security.pam.loginLimits` untouched.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages = [ cfg.package ];
+
+    security.pam.loginLimits = lib.optional (cfg.memlockLimit != null) {
+      domain = "*";
+      type = "hard";
+      item = "memlock";
+      value = toString cfg.memlockLimit;
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ keenanweaver ];
+}
