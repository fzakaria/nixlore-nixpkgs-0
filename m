From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/cloudflared: init
Date: Wed, 07 Oct 2026 21:50:53 +0000
Message-ID: <571515.patch.c1207466dac1@nixpkgs.nixlore.dev>
In-Reply-To: <571515@nixpkgs.nixlore.dev>
References: <571515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571515/commits/c1207466dac117d9593e1c3d93096bfee7f394c3
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tunnel can't connect from within the VM, so only the generated
configuration is checked, using cloudflared's `ingress validate` and
`ingress rule` subcommands. This pins the order in which the ingress
rules are currently generated.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 nixos/tests/all-tests.nix             |  1 +
 nixos/tests/cloudflared.nix           | 51 +++++++++++++++++++++++++++
 pkgs/by-name/cl/cloudflared/tests.nix |  3 ++
 3 files changed, 55 insertions(+)
 create mode 100644 nixos/tests/cloudflared.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5f9d855cc42f..e1387e2dc8aa 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -444,6 +444,7 @@ in
   cloud-init = runTest ./cloud-init.nix;
   cloud-init-hostname = runTest ./cloud-init-hostname.nix;
   cloudcompare = import ./cloudcompare.nix { inherit pkgs runTest; };
+  cloudflared = runTest ./cloudflared.nix;
   cloudlog = runTest ./cloudlog.nix;
   cntr = import ./cntr.nix {
     inherit lib;
diff --git a/nixos/tests/cloudflared.nix b/nixos/tests/cloudflared.nix
new file mode 100644
index 000000000000..2b0d9af0c160
--- /dev/null
+++ b/nixos/tests/cloudflared.nix
@@ -0,0 +1,51 @@
+{ lib, ... }:
+{
+  name = "cloudflared";
+  meta.maintainers = with lib.maintainers; [ arunoruto ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.cloudflared = {
+        enable = true;
+        tunnels.attrs = {
+          credentialsFile = "/dev/null";
+          default = "http_status:404";
+          ingress = {
+            "b.example.com" = "http://localhost:1";
+            "*.example.com" = "http://localhost:2";
+            "a.example.com" = {
+              service = "http://localhost:3";
+              originRequest.noTLSVerify = true;
+            };
+          };
+        };
+      };
+
+      # no internet access in the VM
+      systemd.services.cloudflared-tunnel-attrs.wantedBy = lib.mkForce [ ];
+
+      environment.systemPackages = [ pkgs.cloudflared ];
+    };
+
+  testScript = ''
+    def config_of(tunnel):
+        return machine.succeed(
+            f"systemctl show -P ExecStart cloudflared-tunnel-{tunnel} | grep -o '/nix/store/[^ ]*cloudflared.yml'"
+        ).strip()
+
+    def matched_service(config, url):
+        out = machine.succeed(f"cloudflared tunnel --config {config} ingress rule {url}")
+        return [l.split(": ", 1)[1] for l in out.splitlines() if l.strip().startswith("service:")][0]
+
+    start_all()
+
+    with subtest("Rules given as an attribute set keep their order"):
+        config = config_of("attrs")
+        machine.succeed(f"cloudflared tunnel --config {config} ingress validate")
+        # a is given as an attribute set, so it comes first; then "*" sorts before "b"
+        assert matched_service(config, "https://a.example.com/") == "http://localhost:3"
+        assert matched_service(config, "https://b.example.com/") == "http://localhost:2"
+        assert matched_service(config, "https://example.org/") == "http_status:404"
+  '';
+}
diff --git a/pkgs/by-name/cl/cloudflared/tests.nix b/pkgs/by-name/cl/cloudflared/tests.nix
index 7555af2b1f0d..88d342bba1ef 100644
--- a/pkgs/by-name/cl/cloudflared/tests.nix
+++ b/pkgs/by-name/cl/cloudflared/tests.nix
@@ -5,6 +5,7 @@
   pkgsCross,
   testers,
   cloudflared,
+  nixosTests,
   runCommand,
   wine,
   wine64,
@@ -14,6 +15,8 @@ let
   inherit (stdenv) buildPlatform;
 in
 {
+  inherit (nixosTests) cloudflared;
+
   version = testers.testVersion {
     package = cloudflared;
     command = "cloudflared help";
