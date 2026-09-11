From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.hickory-dns: add basic zone query test
Date: Fri, 11 Sep 2026 03:08:50 +0000
Message-ID: <562104.patch.a10d1e3697da@nixpkgs.nixlore.dev>
In-Reply-To: <562104@nixpkgs.nixlore.dev>
References: <562104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562104/commits/a10d1e3697da55e9e13ebac978a67f9fe4319426
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: OpenAI Codex GPT-6 Astra
---
 nixos/tests/all-tests.nix               |  1 +
 nixos/tests/hickory-dns.nix             | 41 +++++++++++++++++++++++++
 pkgs/by-name/hi/hickory-dns/package.nix |  8 ++++-
 3 files changed, 49 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/hickory-dns.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f62042715f11..20ccce80c725 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -861,6 +861,7 @@ in
   hibernate-systemd-stage-1 = handleTestOn [ "x86_64-linux" ] ./hibernate.nix {
     systemdStage1 = true;
   };
+  hickory-dns = runTest ./hickory-dns.nix;
   hister = runTest ./hister.nix;
   hitch = runTest ./hitch;
   hledger-web = runTest ./hledger-web.nix;
diff --git a/nixos/tests/hickory-dns.nix b/nixos/tests/hickory-dns.nix
new file mode 100644
index 000000000000..341b25b91cc2
--- /dev/null
+++ b/nixos/tests/hickory-dns.nix
@@ -0,0 +1,41 @@
+{ pkgs, ... }:
+{
+  name = "hickory-dns";
+
+  meta.maintainers = with pkgs.lib.maintainers; [ adamcstephens ];
+
+  containers.machine = {
+    environment.systemPackages = [ pkgs.doggo ];
+
+    services.hickory-dns = {
+      enable = true;
+      settings.zones = [
+        {
+          zone = "example.test";
+          file = pkgs.writeText "example.test.zone" ''
+            $ORIGIN example.test.
+            $TTL 3600
+            @ IN SOA ns.example.test. hostmaster.example.test. (1 3600 600 86400 3600)
+            @ IN NS ns.example.test.
+            ns IN A 127.0.0.1
+            www IN A 192.0.2.1
+          '';
+        }
+      ];
+    };
+  };
+
+  testScript = ''
+    import json
+
+    machine.start()
+    machine.wait_for_unit("hickory-dns.service")
+    machine.wait_for_open_port(53)
+
+    response = json.loads(machine.succeed("doggo @127.0.0.1 www.example.test. A --json"))
+    answers = response["responses"][0]["answers"]
+    assert [(answer["name"], answer["type"], answer["address"]) for answer in answers] == [
+        ("www.example.test.", "A", "192.0.2.1")
+    ], response
+  '';
+}
diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 793837cb7a53..e9e9554842f8 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
+  nixosTests,
   rustPlatform,
   versionCheckHook,
 }:
@@ -80,7 +81,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace crates/resolver/src/lib.rs --replace-fail '//! ```rust' '//! ```rust,no_run'
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests = {
+      inherit (nixosTests) hickory-dns;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Rust based DNS client, server, and resolver";
