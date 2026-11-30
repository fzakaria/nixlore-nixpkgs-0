From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/w3m: init
Date: Mon, 30 Nov 2026 09:59:29 +0000
Message-ID: <595488.patch.4da5e0890b85@nixpkgs.nixlore.dev>
In-Reply-To: <595488@nixpkgs.nixlore.dev>
References: <595488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595488/commits/4da5e0890b85628068fea50f138c777ac7678b29
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Anthony Roussel <anthony@roussel.dev>
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/w3m.nix       | 46 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 47 insertions(+)
 create mode 100644 nixos/tests/w3m.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d56cb49cd597..bd6d046de2fc 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2027,6 +2027,7 @@ in
   vscode-remote-ssh = handleTestOn [ "x86_64-linux" ] ./vscode-remote-ssh.nix { };
   vscodium = import ./vscodium.nix { inherit runTest; };
   vsftpd = runTest ./vsftpd.nix;
+  w3m = runTest ./w3m.nix;
   waagent = runTest ./waagent.nix;
   wakapi = runTest ./wakapi.nix;
   wanderer = runTest ./wanderer.nix;
diff --git a/nixos/tests/w3m.nix b/nixos/tests/w3m.nix
new file mode 100644
index 000000000000..0dc0998db19d
--- /dev/null
+++ b/nixos/tests/w3m.nix
@@ -0,0 +1,46 @@
+{ lib, pkgs, ... }:
+
+let
+  page = pkgs.writeText "index.html" /* html */ ''
+    <html>
+      <body>
+        <h1>Hello, w3m</h1>
+        <a href="https://nixos.org">NixOS</a>
+      </body>
+    </html>
+  '';
+in
+{
+  name = "w3m";
+
+  meta.maintainers = with lib.maintainers; [
+    anthonyroussel
+    toastal
+  ];
+
+  containers.machine = {
+    programs.w3m = {
+      enable = true;
+      settings = {
+        tabstop = 4;
+        color = false;
+        use_mouse = true;
+        display_link_number = true;
+      };
+    };
+  };
+
+  testScript = /* python */ ''
+    machine.wait_for_unit("multi-user.target")
+
+    with subtest("settings are written to /etc/w3m/config"):
+        machine.succeed("grep -qx 'tabstop 4' /etc/w3m/config")
+        machine.succeed("grep -qx 'color 0' /etc/w3m/config")
+        machine.succeed("grep -qx 'use_mouse 1' /etc/w3m/config")
+
+    with subtest("w3m reads /etc/w3m/config"):
+        out = machine.succeed("w3m -dump ${page}")
+        assert "Hello, w3m" in out
+        assert "[1] https://nixos.org" in out
+  '';
+}
