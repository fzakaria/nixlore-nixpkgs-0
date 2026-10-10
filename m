From: "SPTApyo" <172824481+SPTApyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/nix-app-center: init module
Date: Sat, 10 Oct 2026 21:14:03 +0000
Message-ID: <572603.patch.7ce7fedc18ce@nixpkgs.nixlore.dev>
In-Reply-To: <572603@nixpkgs.nixlore.dev>
References: <572603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572603/commits/7ce7fedc18ce7204795a828ea94e56361a74b518
X-GitHub-Login: SPTApyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/nix-app-center.nix     | 27 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nix-app-center.nix                | 15 +++++++++++
 5 files changed, 46 insertions(+)
 create mode 100644 nixos/modules/programs/nix-app-center.nix
 create mode 100644 nixos/tests/nix-app-center.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 141327a86ecb..298d9376cf0d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -51,6 +51,8 @@
   Enable session startup with [programs.dux-files.systemd.enable](#opt-programs.dux-files.systemd.enable).
   Register its file-chooser portal with [programs.dux-files.portal.enable](#opt-programs.dux-files.portal.enable).
 
+- [Nix App Center](https://github.com/SPTApyo/nix-app-center), a declarative app store for NixOS and Home Manager. Available as [programs.nix-app-center](#opt-programs.nix-app-center.enable).
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [Atlantis](https://github.com/runatlantis/atlantis), a tool for automating Terraform pull requests. Available as [services.atlantis](#opt-services.atlantis.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e6054cb5673f..717c2b5c91f8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -290,6 +290,7 @@
   ./programs/nethoscope.nix
   ./programs/nexttrace.nix
   ./programs/nh.nix
+  ./programs/nix-app-center.nix
   ./programs/nix-index.nix
   ./programs/nix-ld.nix
   ./programs/nix-required-mounts.nix
diff --git a/nixos/modules/programs/nix-app-center.nix b/nixos/modules/programs/nix-app-center.nix
new file mode 100644
index 000000000000..e5f6cd3cc070
--- /dev/null
+++ b/nixos/modules/programs/nix-app-center.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.nix-app-center;
+in
+{
+  options.programs.nix-app-center = {
+    enable = lib.mkEnableOption "Nix App Center, a declarative app store for NixOS and Home Manager";
+    package = lib.mkPackageOption pkgs "nix-app-center" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    # Applying asks for administrator rights through polkit.
+    security.polkit.enable = true;
+    # GNOME Shell finds the search provider here.
+    environment.pathsToLink = [ "/share/gnome-shell/search-providers" ];
+    services.dbus.packages = [ cfg.package ];
+  };
+
+  meta.maintainers = with lib.maintainers; [ SPTApyo ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9c6ca914b1d8..5a99cab3f4ec 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1258,6 +1258,7 @@ in
   nimdow = runTest ./nimdow.nix;
   nipap = runTest ./web-apps/nipap.nix;
   nitter = runTest ./nitter.nix;
+  nix-app-center = runTest ./nix-app-center.nix;
   nix-config = runTest ./nix-config.nix;
   nix-daemon-firewall = runTest ./nix-daemon-firewall.nix;
   nix-daemon-unprivileged = runTest ./nix-daemon-unprivileged.nix;
diff --git a/nixos/tests/nix-app-center.nix b/nixos/tests/nix-app-center.nix
new file mode 100644
index 000000000000..35d5cf34a359
--- /dev/null
+++ b/nixos/tests/nix-app-center.nix
@@ -0,0 +1,15 @@
+{ lib, ... }:
+
+{
+  name = "nix-app-center";
+  meta.maintainers = with lib.maintainers; [ SPTApyo ];
+
+  nodes.machine.programs.nix-app-center.enable = true;
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("nix-app-center-cli --version | grep -q 'nix-app-center'")
+    machine.succeed("test -e /run/current-system/sw/share/applications/io.github.sptapyo.NixAppCenter.desktop")
+    machine.succeed("test -e /run/current-system/sw/share/gnome-shell/search-providers/io.github.sptapyo.NixAppCenter.search-provider.ini")
+  '';
+}
