From: "Peter Bynum" <pkpbynum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/lix: Add basic VM test for lix daemon
Date: Mon, 29 Jun 2026 16:32:44 +0000
Message-ID: <536721.patch.9f263ff49632@nixpkgs.nixlore.dev>
In-Reply-To: <536721@nixpkgs.nixlore.dev>
References: <536721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536721/commits/9f263ff49632a7cc3b9fd52d5920a135a3bb0a47
X-GitHub-Login: pkpbynum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/lix.nix       | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)
 create mode 100644 nixos/tests/lix.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f75c72b89f98..c8ca69fe6154 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -963,6 +963,7 @@ in
   litestream = runTest ./litestream.nix;
   livebook-service = runTest ./livebook-service.nix;
   livekit = runTest ./networking/livekit.nix;
+  lix = runTest ./lix.nix;
   lk-jwt-service = runTest ./matrix/lk-jwt-service.nix;
   llama-swap = runTest ./web-servers/llama-swap.nix;
   lldap = runTest ./lldap.nix;
diff --git a/nixos/tests/lix.nix b/nixos/tests/lix.nix
new file mode 100644
index 000000000000..f941af3c1233
--- /dev/null
+++ b/nixos/tests/lix.nix
@@ -0,0 +1,21 @@
+{ ... }: {
+  name = "lix";
+
+  nodes.machine = { pkgs, ... }: {
+    nix.package = pkgs.lix;
+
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
+    machine.wait_for_unit("sockets.target")
+    machine.succeed("NIX_REMOTE=daemon nix-build /etc/test.nix")
+  '';
+}
