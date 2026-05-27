From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] caddy: init `caddy.withPlugins` passthru test
Date: Wed, 27 May 2026 14:05:58 +0000
Message-ID: <524860.patch.c35ba24ba1b3@nixpkgs.nixlore.dev>
In-Reply-To: <524860@nixpkgs.nixlore.dev>
References: <524860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524860/commits/c35ba24ba1b35e211edf4bdc920f3ae4b0a5a550
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caddy/package.nix      |  3 +++
 pkgs/by-name/ca/caddy/plugins.test.nix | 36 ++++++++++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/ca/caddy/plugins.test.nix

diff --git a/pkgs/by-name/ca/caddy/package.nix b/pkgs/by-name/ca/caddy/package.nix
index 01b098dfd59a..0f544a4b22e9 100644
--- a/pkgs/by-name/ca/caddy/package.nix
+++ b/pkgs/by-name/ca/caddy/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   callPackage,
   fetchFromGitHub,
+  testers,
   nixosTests,
   caddy,
   installShellFiles,
@@ -21,6 +22,7 @@ buildGoModule (finalAttrs: {
     owner = "caddyserver";
     repo = "caddy";
     tag = "v${finalAttrs.version}";
+    # remember to update hashes for `dist` and `plugins` test!
     hash = "sha256-wzk8KRZfDCbbjRlBwkoKAoMjOhV4xF3yuXUueqtl1xM=";
   };
 
@@ -85,6 +87,7 @@ buildGoModule (finalAttrs: {
 
     tests = {
       inherit (nixosTests) caddy;
+      plugins = testers.runNixOSTest ./plugins.test.nix;
       acme-integration = nixosTests.acme.caddy;
     };
   };
diff --git a/pkgs/by-name/ca/caddy/plugins.test.nix b/pkgs/by-name/ca/caddy/plugins.test.nix
new file mode 100644
index 000000000000..7c223c860436
--- /dev/null
+++ b/pkgs/by-name/ca/caddy/plugins.test.nix
@@ -0,0 +1,36 @@
+{ lib, ... }:
+
+{
+  name = "caddy-plugins";
+  meta.maintainers = with lib.maintainers; [
+    stepbrobd
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.caddy = {
+        enable = true;
+
+        package = pkgs.caddy.withPlugins {
+          plugins = [ "github.com/caddyserver/replace-response@v0.0.0-20250618171559-80962887e4c6" ];
+          hash = "sha256-oj0IpspxslpNZbJFsexh0W2Sja19XRUsbShoCuY6qkQ=";
+        };
+
+        globalConfig = ''
+          order replace after encode
+        '';
+
+        virtualHosts."localhost:80".extraConfig = ''
+          respond "hello world"
+          replace world nixos
+        '';
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("caddy")
+    machine.wait_for_open_port(80)
+    machine.succeed("curl http://localhost | grep nixos")
+  '';
+}
