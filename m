From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo: skip flaky network tests on darwin
Date: Tue, 27 Jan 2026 19:40:33 +0000
Message-ID: <484485.patch.274a7887ce30@nixpkgs.nixlore.dev>
In-Reply-To: <484485@nixpkgs.nixlore.dev>
References: <484485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484485/commits/274a7887ce3011b77e79bfe19776a53ff5f8e24b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exo/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ex/exo/package.nix b/pkgs/by-name/ex/exo/package.nix
index 836ee11bda73..b416735d340e 100644
--- a/pkgs/by-name/ex/exo/package.nix
+++ b/pkgs/by-name/ex/exo/package.nix
@@ -180,6 +180,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     # system_profiler is not available in the sandbox
     "test_tb_parsing"
+
+    # Flaky in the sandbox (even when __darwinAllowLocalNetworking is enabled)
+    # RuntimeError - Attempted to create a NULL object.
+    "test_sleep_on_multiple_items"
+
+    # Flaky in the sandbox (even when __darwinAllowLocalNetworking is enabled)
+    # AssertionError: Expected 2 results, got 0. Errors: {0: "[ring] Couldn't bind socket (error: 1)"}
+    "test_composed_call_works"
   ];
 
   disabledTestPaths = [
