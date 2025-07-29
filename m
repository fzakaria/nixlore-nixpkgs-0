From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/go-httpbin: init
Date: Tue, 29 Jul 2025 14:31:11 +0000
Message-ID: <429368.patch.b6639d9b3ea5@nixpkgs.nixlore.dev>
In-Reply-To: <429368@nixpkgs.nixlore.dev>
References: <429368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429368/commits/b6639d9b3ea548d66cc87f5a9dca4fd89f5cfe6f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e1b8c6c49379913cf22cbcabd9a0d0dade2cfa03)
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/go-httpbin.nix             | 38 ++++++++++++++++++++++++++
 pkgs/by-name/go/go-httpbin/package.nix |  6 +++-
 3 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/go-httpbin.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9de59578a675..5b1e2ed9f81c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -568,6 +568,7 @@ in
   gnupg = handleTest ./gnupg.nix { };
   goatcounter = handleTest ./goatcounter.nix { };
   go-camo = handleTest ./go-camo.nix { };
+  go-httpbin = runTest ./go-httpbin.nix;
   go-neb = runTest ./go-neb.nix;
   gobgpd = handleTest ./gobgpd.nix { };
   gocd-agent = handleTest ./gocd-agent.nix { };
diff --git a/nixos/tests/go-httpbin.nix b/nixos/tests/go-httpbin.nix
new file mode 100644
index 000000000000..318fd8886c58
--- /dev/null
+++ b/nixos/tests/go-httpbin.nix
@@ -0,0 +1,38 @@
+{ lib, ... }:
+
+{
+  name = "go-httpbin";
+  meta.maintainers = with lib.maintainers; [ defelo ];
+
+  nodes.machine = {
+    services.go-httpbin = {
+      enable = true;
+      settings.PORT = 8000;
+    };
+  };
+
+  interactive.nodes.machine = {
+    services.go-httpbin.settings.HOST = "0.0.0.0";
+    networking.firewall.allowedTCPPorts = [ 8000 ];
+    virtualisation.forwardPorts = [
+      {
+        from = "host";
+        host.port = 8000;
+        guest.port = 8000;
+      }
+    ];
+  };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("go-httpbin.service")
+    machine.wait_for_open_port(8000)
+
+    resp = json.loads(machine.succeed("curl localhost:8000/get?foo=bar"))
+    assert resp["args"]["foo"] == ["bar"]
+    assert resp["method"] == "GET"
+    assert resp["origin"] == "127.0.0.1"
+    assert resp["url"] == "http://localhost:8000/get?foo=bar"
+  '';
+}
diff --git a/pkgs/by-name/go/go-httpbin/package.nix b/pkgs/by-name/go/go-httpbin/package.nix
index 752c5b0a643e..9a77b98f4619 100644
--- a/pkgs/by-name/go/go-httpbin/package.nix
+++ b/pkgs/by-name/go/go-httpbin/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nixosTests,
   nix-update-script,
 }:
 
@@ -35,7 +36,10 @@ buildGoModule (finalAttrs: {
     runHook postInstallCheck
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = { inherit (nixosTests) go-httpbin; };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Reasonably complete and well-tested golang port of httpbin, with zero dependencies outside the go stdlib";
