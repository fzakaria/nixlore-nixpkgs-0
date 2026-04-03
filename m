From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/felix86: init program module
Date: Fri, 03 Apr 2026 10:29:53 +0000
Message-ID: <506264.patch.b65aa8283f41@nixpkgs.nixlore.dev>
In-Reply-To: <506264@nixpkgs.nixlore.dev>
References: <506264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506264/commits/b65aa8283f41161dc09593adab5b6eb8d524348d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 +
 nixos/modules/programs/felix86.nix | 63 ++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 nixos/modules/programs/felix86.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9201540632cb..64c17748b697 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -210,6 +210,7 @@
   ./programs/extra-container.nix
   ./programs/fcast-receiver.nix
   ./programs/feedbackd.nix
+  ./programs/felix86.nix
   ./programs/firefox.nix
   ./programs/firejail.nix
   ./programs/fish.nix
diff --git a/nixos/modules/programs/felix86.nix b/nixos/modules/programs/felix86.nix
new file mode 100644
index 000000000000..6b3ec130fdf0
--- /dev/null
+++ b/nixos/modules/programs/felix86.nix
@@ -0,0 +1,63 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.felix86;
+
+  package-wrapped = pkgs.symlinkJoin {
+    name = "felix86";
+    paths = [ cfg.package ];
+    nativeBuildInputs = [ pkgs.makeWrapper ];
+    postBuild = ''
+      wrapProgram $out/bin/felix86 \
+      --set-default FELIX86_ROOTFS ${lib.escapeShellArg cfg.rootfs}
+    '';
+  };
+in
+
+{
+  options.programs.felix86 = {
+    enable = lib.mkEnableOption "felix86 x86/x86-64 userspace emulator";
+    package = lib.mkPackageOption pkgs "felix86" { };
+
+    rootfs = lib.mkOption {
+      type = lib.types.path;
+      example = "/opt/felix86/rootfs";
+      description = "Path to the rootfs for felix86.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [
+      package-wrapped
+    ];
+
+    # register binfmt_misc for transparent x86/x86-64 execution
+    boot.binfmt.registrations =
+      let
+        commonOptions = {
+          interpreter = "${package-wrapped}/bin/felix86";
+
+          # https://www.kernel.org/doc/html/latest/admin-guide/binfmt-misc.html
+          openBinary = true;
+          matchCredentials = true;
+          fixBinary = true;
+        };
+      in
+      {
+        felix86-x86_64 = commonOptions // {
+          magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x3e\x00'';
+          mask = ''\xff\xff\xff\xff\xff\xfe\xfe\x00\x00\x00\x00\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
+        };
+
+        felix86-i386 = commonOptions // {
+          magicOrExtension = ''\x7fELF\x01\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x03\x00'';
+          mask = ''\xff\xff\xff\xff\xff\xfe\xfe\x00\x00\x00\x00\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
+        };
+      };
+  };
+}
