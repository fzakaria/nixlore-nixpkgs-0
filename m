From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/nix-daemon: Add VM test for local store
Date: Mon, 29 Jun 2026 16:32:43 +0000
Message-ID: <536721.patch.d48c2f788622@nixpkgs.nixlore.dev>
In-Reply-To: <536721@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721/commits/d48c2f788622d9da064c7235eb4f676cb2276ccd
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/nix-local-store.nix | 26 ++++++++++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/tests/nix-local-store.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 93de2aeb2ded..f75c72b89f98 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1179,6 +1179,7 @@ in
   nix-daemon-firewall = runTest ./nix-daemon-firewall.nix;
   nix-daemon-unprivileged = runTest ./nix-daemon-unprivileged.nix;
   nix-ld = runTest ./nix-ld.nix;
+  nix-local-store = runTest ./nix-local-store.nix;
   nix-misc = handleTest ./nix/misc.nix { };
   nix-required-mounts = runTest ./nix-required-mounts;
   nix-serve = runTest ./nix-serve.nix;
diff --git a/nixos/tests/nix-local-store.nix b/nixos/tests/nix-local-store.nix
new file mode 100644
index 000000000000..c4b98b0e3a1c
--- /dev/null
+++ b/nixos/tests/nix-local-store.nix
@@ -0,0 +1,26 @@
+{ ... }: {
+  name = "nix-local-store";
+
+  nodes.machine = { pkgs, ... }: {
+    nix.daemon.enable = false;
+    nix.settings = {
+      experimental-features = [ "nix-command" ];
+      log-lines = 26;
+    };
+    # Easiest way to get a file onto the machine
+    environment.etc."test.nix".text = ''
+      derivation {
+        name = "test";
+        builder = "/bin/sh";
+        args = [ "-c" "echo succeeded > $out" ];
+        system = "${pkgs.stdenv.hostPlatform.system}";
+      }
+    '';
+  };
+  testScript = ''
+    start_all()
+    machine.succeed("nix-build /etc/test.nix")
+    log_lines = machine.succeed("nix config show log-lines").strip()
+    assert int(log_lines) == 26, "Nix settings not respected by local store"
+  '';
+}
