From: "dodry-question" <rufor13526@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpntui: init at 1.0.1
Date: Fri, 13 Nov 2026 02:33:10 +0000
Message-ID: <587475.patch.4ab8df4ac343@nixpkgs.nixlore.dev>
In-Reply-To: <587475@nixpkgs.nixlore.dev>
References: <587475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587475/commits/4ab8df4ac343e128932d6803e74b65a47b0c0154
X-GitHub-Login: dodry-question
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash Free)
---
 maintainers/maintainer-list.nix               |  5 ++
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/vpntui.nix             | 46 +++++++++++
 pkgs/by-name/vp/vpntui/package.nix            | 80 +++++++++++++++++++
 5 files changed, 134 insertions(+)
 create mode 100644 nixos/modules/programs/vpntui.nix
 create mode 100644 pkgs/by-name/vp/vpntui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4a85ad301573..c295d9eb4d31 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7656,6 +7656,11 @@
     githubId = 131907205;
     name = "David Thievon";
   };
+  dodry-question = {
+    github = "dodry-question";
+    githubId = 208013669;
+    name = "dodry";
+  };
   dolphindalt = {
     email = "dolphindalt@gmail.com";
     github = "dolphindalt";
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 79d06bf703b8..65c2fafb45db 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [vpntui](#opt-programs.vpntui.enable) runs selected applications through an Xray-based VPN in an isolated network namespace.
+
 - Management of `$XDG_*_HOME` environment variables from [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/). Available as [xdg.directories](#opt-xdg.directories.enable).
 
 - Enable [Dux Calendar](#opt-programs.dux-calendar.enable):
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 69be155851b4..2d11ee3854ad 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -365,6 +365,7 @@
   ./programs/virt-manager.nix
   ./programs/vivid.nix
   ./programs/vlc.nix
+  ./programs/vpntui.nix
   ./programs/vscode.nix
   ./programs/wavemon.nix
   ./programs/wayland/dux-shell.nix
diff --git a/nixos/modules/programs/vpntui.nix b/nixos/modules/programs/vpntui.nix
new file mode 100644
index 000000000000..f5e2f2c58ac2
--- /dev/null
+++ b/nixos/modules/programs/vpntui.nix
@@ -0,0 +1,46 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.vpntui;
+  helper = "${cfg.package}/libexec/vpntui/run-vpn";
+in
+{
+  options.programs.vpntui = {
+    enable = lib.mkEnableOption "vpntui, a per-application VPN panel built on Xray";
+
+    package = lib.mkPackageOption pkgs "vpntui" { };
+
+    users = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "alice" ];
+      description = ''
+        Users allowed to run the vpntui helper without a password.  The helper
+        only creates a network namespace, starts Xray in it and runs the
+        selected application as the invoking user; it never executes
+        user-owned binaries as root.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.sessionVariables.VPNTUI_HELPER = helper;
+
+    security.sudo.extraRules = map (user: {
+      users = [ user ];
+      commands = [
+        {
+          command = helper;
+          options = [ "NOPASSWD" ];
+        }
+      ];
+    }) cfg.users;
+  };
+}
diff --git a/pkgs/by-name/vp/vpntui/package.nix b/pkgs/by-name/vp/vpntui/package.nix
new file mode 100644
index 000000000000..298ff370f62c
--- /dev/null
+++ b/pkgs/by-name/vp/vpntui/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  xray,
+  iproute2,
+  util-linux,
+  slirp4netns,
+  curl,
+  libnotify,
+  coreutils,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "vpntui";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dodry-question";
+    repo = "vpntui";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PJPCHngyTeu8xZYWuzZ5yppGhPAwhi/2KjtTaiA5pcY=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    textual
+    rich
+  ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    install -Dm755 $src/src/vpntui/privileged/run-vpn $out/libexec/vpntui/run-vpn
+    patchShebangs $out/libexec/vpntui/run-vpn
+
+    wrapProgram $out/libexec/vpntui/run-vpn \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          iproute2
+          util-linux
+          slirp4netns
+          libnotify
+          coreutils
+        ]
+      }
+
+    wrapProgram $out/bin/vpntui \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          xray
+          iproute2
+          util-linux
+          slirp4netns
+          curl
+          libnotify
+        ]
+      }
+  '';
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  # The remaining tests need a TTY, root or a live Xray core.
+  enabledTestPaths = [
+    "tests/test_config.py"
+    "tests/test_subscription.py"
+  ];
+
+  meta = {
+    description = "Per-application VPN control panel built on Xray";
+    homepage = "https://github.com/dodry-question/vpntui";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dodry-question ];
+    platforms = lib.platforms.linux;
+    mainProgram = "vpntui";
+  };
+})
