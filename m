From: "Eduardo Maia" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prometheus: add speedtest-ookla-exporter tests
Date: Fri, 05 Dec 2025 03:03:24 +0000
Message-ID: <467982.patch.342de7a35ab3@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982/commits/342de7a35ab30981b9db538eb97c535aa39080b3
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add tests for the prometheus-speedtest-ookla-exporter, enabling service, debug mode, and refresh interval configuration. Also links the test in the package's passthru.tests for integration with NixOS test infrastructure.
---
 nixos/tests/prometheus-exporters.nix             | 16 ++++++++++++++++
 .../package.nix                                  |  3 +++
 2 files changed, 19 insertions(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 990dc02a5ab8..afeade92ce60 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1750,6 +1750,22 @@ let
         '';
       };
 
+    speedtest-ookla =
+      { ... }:
+      {
+        exporterConfig = {
+          enable = true;
+          debug = true;
+          refreshInterval = "1h";
+        };
+
+        exporterTest = ''
+          wait_for_unit("prometheus-speedtest-ookla-exporter.service")
+          wait_for_open_port(9876)
+          succeed("curl -sSf http://localhost:9876")
+        '';
+      };
+
     storagebox =
       { ... }:
       {
diff --git a/pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix
index f1ec901d60fa..37e2659d695f 100644
--- a/pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix
@@ -2,6 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
+  nixosTests,
 }:
 buildGoModule (finalAttrs: {
   pname = "speedtest-ookla-exporter";
@@ -26,6 +27,8 @@ buildGoModule (finalAttrs: {
     "-X main.version=${finalAttrs.version}"
   ];
 
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) speedtest-ookla; };
+
   meta = {
     homepage = "https://github.com/caarlos0/speedtest-exporter";
     description = "Exports speedtests as prometheus metrics";
