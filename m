From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.proton-vpn: init
Date: Mon, 16 Nov 2026 19:39:46 +0000
Message-ID: <589141.patch.7d678686b5a3@nixpkgs.nixlore.dev>
In-Reply-To: <589141@nixpkgs.nixlore.dev>
References: <589141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589141/commits/7d678686b5a39145ab73ce0117ab681db1febdae
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/proton-vpn.nix           | 70 ++++++++++++++++++++++++++++
 pkgs/by-name/pr/proton-vpn/linux.nix |  2 +
 3 files changed, 73 insertions(+)
 create mode 100644 nixos/tests/proton-vpn.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 026496cd63ab..5ed90b5808b7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1562,6 +1562,7 @@ in
   };
   prosody = runTest ./xmpp/prosody.nix;
   prosody-mysql = handleTest ./xmpp/prosody-mysql.nix { };
+  proton-vpn = runTest ./proton-vpn.nix;
   prowlarr = runTest ./prowlarr.nix;
   proxy = runTest ./proxy.nix;
   pt2-clone = runTest ./pt2-clone.nix;
diff --git a/nixos/tests/proton-vpn.nix b/nixos/tests/proton-vpn.nix
new file mode 100644
index 000000000000..bc339e0a1029
--- /dev/null
+++ b/nixos/tests/proton-vpn.nix
@@ -0,0 +1,70 @@
+{ pkgs, ... }:
+let
+  python = pkgs.python3.withPackages (ps: [ ps.proton-vpn-daemon ]);
+  checkBackends = pkgs.writeText "check-proton-vpn-backends.py" ''
+    import gi
+    gi.require_version("NM", "1.0")
+    from gi.repository import NM
+    from proton.loader import Loader
+
+    assert any(p.get_name() == "protun" for p in NM.VpnPluginInfo.list_load())
+    assert Loader.get("split_tunneling").__name__ == "SplitTunnelingDbusClient"
+  '';
+in
+{
+  name = "proton-vpn";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ schembriaiden ];
+
+  nodes.machine = {
+    imports = [ ../modules/programs/proton-vpn.nix ];
+    programs.proton-vpn.gui.enable = true;
+    users.users.alice.isNormalUser = true;
+    virtualisation.memorySize = 2048;
+  };
+
+  nodes.cli = {
+    imports = [ ../modules/programs/proton-vpn.nix ];
+    programs.proton-vpn.cli.enable = true;
+    users.users.alice.isNormalUser = true;
+    virtualisation.memorySize = 2048;
+  };
+
+  testScript = ''
+    machine.wait_for_unit("NetworkManager.service")
+    machine.wait_for_unit("me.proton.vpn.split_tunneling.service")
+    machine.succeed("install -d -o alice -m 700 /run/user/1000")
+
+    with subtest("GUI-only installation"):
+        machine.succeed("test -x /run/current-system/sw/bin/protonvpn-app")
+        machine.fail("test -e /run/current-system/sw/bin/protonvpn")
+
+    with subtest("NetworkManager plugin"):
+        machine.succeed("test -e /etc/NetworkManager/VPN/nm-protun.name")
+        machine.succeed("test -x $(sed -n 's/^program=//p' /etc/NetworkManager/VPN/nm-protun.name)")
+
+    with subtest("Split tunneling daemon and system bus policy"):
+        # The daemon compiles and loads its eBPF socket program before exporting
+        # this interface, so a successful call also checks the kernel headers.
+        machine.wait_until_succeeds(
+            "su - alice -c 'busctl --system call me.proton.vpn.split_tunneling "
+            "/me/proton/vpn/split_tunneling me.proton.vpn.split_tunneling GetAllConfigs'"
+        )
+
+    with subtest("Backend discovery as an ordinary user"):
+        machine.succeed(
+            "su - alice -c 'XDG_RUNTIME_DIR=/run/user/1000 "
+            "GI_TYPELIB_PATH=${pkgs.networkmanager}/lib/girepository-1.0 "
+            "${python}/bin/python ${checkBackends}'"
+        )
+
+    with subtest("CLI-only installation"):
+        cli.wait_for_unit("NetworkManager.service")
+        cli.fail("systemctl cat me.proton.vpn.split_tunneling.service")
+        cli.fail("test -e /etc/NetworkManager/VPN/nm-protun.name")
+        cli.fail("test -e /etc/dbus-1/system.d/me.proton.vpn.split_tunneling.conf")
+        cli.fail("test -e /run/current-system/sw/bin/protonvpn-app")
+        cli.succeed("install -d -o alice -m 700 /run/user/1000")
+        cli.succeed("su - alice -c 'XDG_RUNTIME_DIR=/run/user/1000 protonvpn --help'")
+  '';
+}
diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index 48ff8f371143..cadd9be33e4c 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -10,6 +10,7 @@
   wrapGAppsHook4,
   writableTmpDirAsHomeHook,
   nix-update-script,
+  nixosTests,
   withIndicator ? true,
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -90,6 +91,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   passthru.updateScript = nix-update-script { };
+  passthru.tests.proton-vpn = nixosTests.proton-vpn;
 
   meta = meta // {
     platforms = lib.platforms.linux;
