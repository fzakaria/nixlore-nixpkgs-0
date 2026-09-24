From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/jail-ai: init
Date: Thu, 24 Sep 2026 14:31:28 +0000
Message-ID: <566530.patch.49c59ab5e4db@nixpkgs.nixlore.dev>
In-Reply-To: <566530@nixpkgs.nixlore.dev>
References: <566530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566530/commits/49c59ab5e4db4cf213bf6faf2d3c03322227e685
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wraps jail-ai-ebpf-loader with the capabilities its eBPF host blocker needs.

Assisted-by: Claude Code (claude-opus-5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/jail-ai.nix            | 58 +++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/jail-ai.nix                       | 64 +++++++++++++++++++
 pkgs/by-name/ja/jail-ai/package.nix           |  4 ++
 6 files changed, 130 insertions(+)
 create mode 100644 nixos/modules/programs/jail-ai.nix
 create mode 100644 nixos/tests/jail-ai.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b4f95457eef0..a4a77a3bc82d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -38,6 +38,8 @@
 
 - [Cardwire](https://github.com/OpenGamingCollective/cardwire), a GPU manager for Linux that uses eBPF+LSM hooks to control GPUs. Available as [services.cardwired](#opt-services.cardwired.enable).
 
+- [jail-ai](https://github.com/cyrinux/jail-ai), a podman-based sandbox for AI coding agents, together with the setcap wrapper its eBPF host-blocking filter needs. Available as [programs.jail-ai](#opt-programs.jail-ai.enable).
+
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
 - [udp514-journal](https://github.com/eworm-de/udp514-journal), a service to forward remote syslog messages to systemd-journal. Available as [services.udp514-journal](#opt-services.udp514-journal.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1ad91b265901..e9556c035fdf 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -254,6 +254,7 @@
   ./programs/ioquake3.nix
   ./programs/iotop.nix
   ./programs/jai-jail.nix
+  ./programs/jail-ai.nix
   ./programs/java.nix
   ./programs/joycond-cemuhook.nix
   ./programs/k3b.nix
diff --git a/nixos/modules/programs/jail-ai.nix b/nixos/modules/programs/jail-ai.nix
new file mode 100644
index 000000000000..9616039061ce
--- /dev/null
+++ b/nixos/modules/programs/jail-ai.nix
@@ -0,0 +1,58 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.jail-ai;
+in
+{
+  options.programs.jail-ai = {
+    enable = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to install jail-ai and a setcap wrapper for
+        `jail-ai-ebpf-loader`, the helper it uses to load its eBPF host
+        blocker. The helper needs `CAP_BPF` and `CAP_NET_ADMIN`; without the
+        wrapper, creating a jail fails unless `--no-block-host` is passed.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "jail-ai" { };
+
+    group = lib.mkOption {
+      type = with lib.types; nullOr str;
+      default = null;
+      example = "jail-ai";
+      description = ''
+        Restrict the eBPF loader to members of this group. When null, it stays
+        executable by everyone, like the `setcap` setup documented upstream.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.package.withEbpf or false;
+        message = "programs.jail-ai requires a jail-ai built with `withEbpf = true`.";
+      }
+    ];
+
+    environment.systemPackages = [ cfg.package ];
+
+    # jail-ai looks the loader up in PATH, which finds /run/wrappers/bin first.
+    security.wrappers.jail-ai-ebpf-loader = {
+      source = "${cfg.package}/bin/jail-ai-ebpf-loader";
+      capabilities = "cap_bpf,cap_net_admin+ep";
+      owner = "root";
+      group = if cfg.group == null then "root" else cfg.group;
+      permissions = if cfg.group == null then "u+rx,g+x,o+x" else "u+rx,g+x";
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ FlorianFranzen ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index c004c98fe64e..be18783f8b75 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -945,6 +945,7 @@ in
   isolate = runTest ./isolate.nix;
   isso = runTest ./isso.nix;
   jackett = runTest ./jackett.nix;
+  jail-ai = runTest ./jail-ai.nix;
   jellyfin = runTest ./jellyfin.nix;
   jenkins = runTest ./jenkins.nix;
   jenkins-cli = runTest ./jenkins-cli.nix;
diff --git a/nixos/tests/jail-ai.nix b/nixos/tests/jail-ai.nix
new file mode 100644
index 000000000000..9188efebcf2f
--- /dev/null
+++ b/nixos/tests/jail-ai.nix
@@ -0,0 +1,64 @@
+{ lib, ... }:
+
+{
+  name = "jail-ai";
+  meta.maintainers = with lib.maintainers; [ FlorianFranzen ];
+
+  nodes = {
+    machine = {
+      imports = [ ./common/user-account.nix ];
+      programs.jail-ai.enable = true;
+    };
+
+    restricted = {
+      imports = [ ./common/user-account.nix ];
+      programs.jail-ai = {
+        enable = true;
+        group = "jail-ai";
+      };
+      users.groups.jail-ai.members = [ "alice" ];
+    };
+  };
+
+  testScript = ''
+    loader = "/run/wrappers/bin/jail-ai-ebpf-loader"
+
+
+    def loader_runs(machine, user):
+        """The loader exits non-zero on empty stdin, but only after it has
+        confirmed that it holds the capabilities it needs."""
+        out = machine.fail(f"su -l {user} -c '{loader} </dev/null' 2>&1")
+        assert "Missing required capabilities" not in out, out
+        assert "Failed to read request" in out, out
+
+
+    with subtest("wrapper is world-executable by default"):
+        machine.wait_for_unit("multi-user.target")
+        machine.succeed("jail-ai --help")
+
+        # jail-ai looks the loader up in PATH, so it has to resolve there.
+        found = machine.succeed("su -l alice -c 'command -v jail-ai-ebpf-loader'").strip()
+        assert found == loader, found
+
+        caps = machine.succeed(f"getcap {loader}")
+        assert "cap_bpf" in caps, caps
+        assert "cap_net_admin" in caps, caps
+
+        stat = machine.succeed(f"stat -c '%a %U %G' {loader}").strip()
+        assert stat == "511 root root", stat
+
+        loader_runs(machine, "alice")
+        loader_runs(machine, "bob")
+
+    with subtest("group restricts the wrapper to its members"):
+        restricted.wait_for_unit("multi-user.target")
+
+        stat = restricted.succeed(f"stat -c '%a %U %G' {loader}").strip()
+        assert stat == "510 root jail-ai", stat
+
+        loader_runs(restricted, "alice")
+
+        out = restricted.fail(f"su -l bob -c '{loader} </dev/null' 2>&1")
+        assert "Permission denied" in out, out
+  '';
+}
diff --git a/pkgs/by-name/ja/jail-ai/package.nix b/pkgs/by-name/ja/jail-ai/package.nix
index b65e54380a86..dc92d67b99d9 100644
--- a/pkgs/by-name/ja/jail-ai/package.nix
+++ b/pkgs/by-name/ja/jail-ai/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   bpf-linker,
   installShellFiles,
+  nixosTests,
   nix-update-script,
   # Also build the eBPF host blocker and its privileged loader.
   withEbpf ? true,
@@ -69,6 +70,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru = {
     inherit withEbpf;
+    tests = {
+      inherit (nixosTests) jail-ai;
+    };
     updateScript = nix-update-script { };
   };
 
