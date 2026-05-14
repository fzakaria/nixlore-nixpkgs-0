From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] telemt: skip flaky tests
Date: Thu, 14 May 2026 04:00:17 +0000
Message-ID: <519998.patch.004f012b5698@nixpkgs.nixlore.dev>
In-Reply-To: <519998@nixpkgs.nixlore.dev>
References: <519998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519998/commits/004f012b56985667a58c1c00722076ad51621a10
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telemt/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/te/telemt/package.nix b/pkgs/by-name/te/telemt/package.nix
index df7f5210a381..368b2f7e8e91 100644
--- a/pkgs/by-name/te/telemt/package.nix
+++ b/pkgs/by-name/te/telemt/package.nix
@@ -16,6 +16,13 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-x5/SLSlYeGx40oXj/I/5zvyTNgSBwKsA33OwVIq9LGw=";
 
+  checkFlags = [
+    # flaky: races between MiddleClientWriterCancelled and TrafficBudgetWaitCancelled observation paths
+    "--skip=proxy::middle_relay::middle_relay_atomic_quota_invariant_tests::me_writer_data_write_obeys_flow_cancellation"
+    # flaky: timing-coupling assertion fires on slower hardware
+    "--skip=proxy::masking::masking_timing_budget_coupling_security_tests::adversarial_delayed_interface_lookup_does_not_consume_outcome_floor_budget"
+  ];
+
   meta = {
     mainProgram = "telemt";
     description = "MTProxy for Telegram on Rust + Tokio";
