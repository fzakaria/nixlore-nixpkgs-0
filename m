From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-smartctl-exporter: 0.14.0 -> 0.15.0
Date: Wed, 07 Oct 2026 09:07:37 +0000
Message-ID: <571225.patch.1755791cb1ac@nixpkgs.nixlore.dev>
In-Reply-To: <571225@nixpkgs.nixlore.dev>
References: <571225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571225/commits/1755791cb1acc08ef08bbc90c3aad540bc82b58b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/prometheus-community/smartctl_exporter/releases/tag/v0.15.0

Co-Authored-By: Martin Weinelt <hexa@darmstadt.ccc.de>
---
 nixos/tests/prometheus-exporters.nix                     | 2 +-
 pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix | 7 ++++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 3a87fe348c9d..41a036598822 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -1742,7 +1742,7 @@ let
         };
         exporterTest = ''
           wait_until_succeeds(
-              'journalctl -eu prometheus-smartctl-exporter.service -o cat | grep "Unable to detect device type"'
+              'journalctl -eu prometheus-smartctl-exporter.service -o cat | grep -q "devices=/dev/vda"'
           )
         '';
       };
diff --git a/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix b/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix
index c0a0b6fb67bf..c9c64d011058 100644
--- a/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-smartctl-exporter/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "smartctl_exporter";
-  version = "0.14.0";
+  version = "0.15.0";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "smartctl_exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9woQgqkPYKMu8p35aeSv3ua1l35BuMzFT4oCVpmyG2E=";
+    hash = "sha256-HwyVczHaXjc7e53mKr0TQ5JgGaFKiuRK7b6K+Z1kucw=";
   };
 
-  vendorHash = "sha256-bDO7EgCjmObNaYHllczDKuFyKTKH0iCFDSLke6VMsHI=";
+  vendorHash = "sha256-Grw8k8nSJYBWQCfSf9HSNjIuyk2UIUaRoFQYtnG8668=";
 
   postPatch = ''
     substituteInPlace main.go README.md \
@@ -31,6 +31,7 @@ buildGoModule (finalAttrs: {
   passthru.tests = { inherit (nixosTests.prometheus-exporters) smartctl; };
 
   meta = {
+    changelog = "https://github.com/prometheus-community/smartctl_exporter/releases/tag/${finalAttrs.src.tag}";
     description = "Export smartctl statistics for Prometheus";
     mainProgram = "smartctl_exporter";
     homepage = "https://github.com/prometheus-community/smartctl_exporter";
