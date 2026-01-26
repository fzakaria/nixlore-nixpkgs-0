From: "Johan Thomsen" <write@ownrisk.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coredns: fix externalPlugins by 'go mod vendor' after 'go generate'
Date: Mon, 26 Jan 2026 09:48:34 +0000
Message-ID: <483923.patch.cf5a2b6456f2@nixpkgs.nixlore.dev>
In-Reply-To: <483923@nixpkgs.nixlore.dev>
References: <483923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483923/commits/cf5a2b6456f2e8c5f44e79d59aba25bd7f83f6a4
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- also add a nixos test that covers the external plugins case
---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/coredns.nix             | 42 +++++++++++++++++++++++++++++
 pkgs/by-name/co/coredns/package.nix |  2 ++
 3 files changed, 45 insertions(+)
 create mode 100644 nixos/tests/coredns.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index da285ba3e7d0..a8d4c421ae1f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -407,6 +407,7 @@ in
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
   convos = runTest ./convos.nix;
+  coredns = runTest ./coredns.nix;
   corerad = runTest ./corerad.nix;
   corteza = runTest ./corteza.nix;
   cosmic = runTest {
diff --git a/nixos/tests/coredns.nix b/nixos/tests/coredns.nix
new file mode 100644
index 000000000000..7f0c8dc8da3a
--- /dev/null
+++ b/nixos/tests/coredns.nix
@@ -0,0 +1,42 @@
+{ pkgs, ... }:
+{
+  name = "coredns";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ johanot ];
+  };
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.dnsutils ];
+      services.coredns = {
+        enable = true;
+        config = ''
+          .:10053 {
+                ipecho {
+                  domain test.nixos.org
+                  ttl 2629800
+                }
+              }
+        '';
+        package = pkgs.coredns.override {
+          externalPlugins = [
+            {
+              name = "ipecho";
+              repo = "github.com/Eun/coredns-ipecho";
+              version = "224170ebca45cc59c6b071d280a18f42d1ff130c";
+              position = "start-of-file";
+            }
+          ];
+          vendorHash = "sha256-dNxHpXkiqz7B/JhZdxfZluIHFVXILlSm3XtB+v/EoMY=";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("coredns.service")
+    machine.wait_for_open_port(10053)
+    machine.succeed("dig @127.0.0.1 -p 10053 127.0.0.2.test.nixos.org A +short | grep 127.0.0.2")
+  '';
+}
diff --git a/pkgs/by-name/co/coredns/package.nix b/pkgs/by-name/co/coredns/package.nix
index dc4d4f26cefe..cd3626c21d2e 100644
--- a/pkgs/by-name/co/coredns/package.nix
+++ b/pkgs/by-name/co/coredns/package.nix
@@ -78,6 +78,7 @@ buildGoModule (finalAttrs: {
     for src in ${toString (attrsToSources externalPlugins)}; do go get $src; done
     go mod vendor
     CC= GOOS= GOARCH= go generate
+    go mod vendor
     go mod tidy
   '';
 
@@ -134,6 +135,7 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru.tests = {
+    coredns-external-plugins = nixosTests.coredns;
     kubernetes-single-node = nixosTests.kubernetes.dns-single-node;
     kubernetes-multi-node = nixosTests.kubernetes.dns-multi-node;
   };
