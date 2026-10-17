From: "Sirenfal" <avosirenfal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/publicsuffix-list: init module
Date: Sat, 17 Oct 2026 04:45:48 +0000
Message-ID: <575126.patch.b8f9555d8bec@nixpkgs.nixlore.dev>
In-Reply-To: <575126@nixpkgs.nixlore.dev>
References: <575126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575126/commits/b8f9555d8becf913d133b8b3e16aa24f2b5e328a
X-GitHub-Login: avosirenfal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/security/publicsuffix-list.nix | 37 ++++++++++++++++++++
 2 files changed, 38 insertions(+)
 create mode 100644 nixos/modules/security/publicsuffix-list.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ad5c35b890d7..54150862c889 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -430,6 +430,7 @@
   ./security/pam_mount.nix
   ./security/please.nix
   ./security/polkit.nix
+  ./security/publicsuffix-list.nix
   ./security/rtkit.nix
   ./security/run0.nix
   ./security/soteria.nix
diff --git a/nixos/modules/security/publicsuffix-list.nix b/nixos/modules/security/publicsuffix-list.nix
new file mode 100644
index 000000000000..ace20066f166
--- /dev/null
+++ b/nixos/modules/security/publicsuffix-list.nix
@@ -0,0 +1,37 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.networking.publicSuffixList;
+in
+{
+  options.networking.publicSuffixList = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to install the public suffix list at
+        {file}`/etc/publicsuffix/public_suffix_list.dafsa`, where libpsl loads
+        it at runtime.
+
+        If disabled, programs using libpsl will fall back to the copy compiled
+        into the library, which is only updated when libpsl itself is.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "publicsuffix-list-dafsa" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # libpsl relies on file timestamps to decide whether to use the dist list
+    # so we cannot symlink to the store here because the timestamp would be EPOCH
+    environment.etc."publicsuffix/public_suffix_list.dafsa" = {
+      source = "${cfg.package}/share/publicsuffix/public_suffix_list.dafsa";
+      mode = "0444";
+    };
+  };
+}
