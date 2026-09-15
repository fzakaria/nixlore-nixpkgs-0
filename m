From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/showmethekey: init module
Date: Tue, 15 Sep 2026 00:12:41 +0000
Message-ID: <563382.patch.753fb1287fd9@nixpkgs.nixlore.dev>
In-Reply-To: <563382@nixpkgs.nixlore.dev>
References: <563382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563382/commits/753fb1287fd9cc5ebcff028aa0e048209146c3f0
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix           |  1 +
 nixos/modules/programs/showmethekey.nix | 53 +++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 nixos/modules/programs/showmethekey.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e808c64ecaa7..2ed87667ecf7 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -326,6 +326,7 @@
   ./programs/sedutil.nix
   ./programs/shadow.nix
   ./programs/sharing.nix
+  ./programs/showmethekey.nix
   ./programs/singularity.nix
   ./programs/skim.nix
   ./programs/slock.nix
diff --git a/nixos/modules/programs/showmethekey.nix b/nixos/modules/programs/showmethekey.nix
new file mode 100644
index 000000000000..1958f0e1ec60
--- /dev/null
+++ b/nixos/modules/programs/showmethekey.nix
@@ -0,0 +1,53 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.showmethekey;
+in
+{
+  options.programs.showmethekey = {
+    enable = lib.mkEnableOption "showmethekey, an on-screen key caster";
+
+    useSetuidWrapper = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to wrap showmethekey-cli with setuid root privileges
+        to avoid using pkexec.
+
+        Warning: This allows any local process under your user account
+        to execute showmethekey-cli and capture raw input events.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      (
+        if cfg.useSetuidWrapper then
+          pkgs.showmethekey.overrideAttrs (old: {
+            postPatch = (old.postPatch or "") + ''
+              substituteInPlace showmethekey-gtk/smtk-keys-emitter.c \
+                --replace-fail 'PKEXEC_PATH,' '"/run/wrappers/bin/showmethekey-cli",' \
+                --replace-fail 'PACKAGE_BINDIR "/showmethekey-cli",' ""
+            '';
+          })
+        else
+          pkgs.showmethekey
+      )
+    ];
+
+    security.wrappers = lib.mkIf cfg.useSetuidWrapper {
+      showmethekey-cli = {
+        owner = "root";
+        group = "root";
+        source = lib.getExe' pkgs.showmethekey "showmethekey-cli";
+        setuid = true;
+      };
+    };
+  };
+}
