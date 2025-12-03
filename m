From: "Eduardo Maia" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prometheus: add fastcom-exporter tests
Date: Wed, 03 Dec 2025 02:09:14 +0000
Message-ID: <467350.patch.0316162c7ee9@nixpkgs.nixlore.dev>
In-Reply-To: <467350@nixpkgs.nixlore.dev>
References: <467350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467350/commits/0316162c7ee9a26f4348ac9a9268c4505826696e
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add tests for the prometheus-fastcom-exporter, enabling service, debug mode, and refresh interval configuration. Also links the test in the package's passthru.tests for integration with NixOS test infrastructure.
---
 nixos/tests/prometheus-exporters.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 990dc02a5ab8..b96561816094 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -490,6 +490,22 @@ let
         '';
       };
 
+    fastcom =
+      { ... }:
+      {
+        exporterConfig = {
+          enable = true;
+          debug = true;
+          refreshInterval = "1h";
+        };
+
+        exporterTest = ''
+          wait_for_unit("prometheus-fastcom-exporter.service")
+          wait_for_open_port(9877)
+          succeed("curl -sSf http://localhost:9877")
+        '';
+      };
+
     fastly =
       { pkgs, ... }:
       {
