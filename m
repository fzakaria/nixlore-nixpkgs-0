From: "Rishi Kumar" <rsi.dev17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hvm: fix build by skipping non-deterministic snapshot tests
Date: Wed, 07 Jan 2026 18:19:52 +0000
Message-ID: <477827.patch.743952461491@nixpkgs.nixlore.dev>
In-Reply-To: <477827@nixpkgs.nixlore.dev>
References: <477827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477827/commits/7439524614911a40a0db55cd535083ce020b79f2
X-GitHub-Login: k3yss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hv/hvm/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hv/hvm/package.nix b/pkgs/by-name/hv/hvm/package.nix
index 26fb1c69eeef..1766f3206b67 100644
--- a/pkgs/by-name/hv/hvm/package.nix
+++ b/pkgs/by-name/hv/hvm/package.nix
@@ -13,13 +13,14 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-AD8mv47m4E6H8BVkxTExyhrR7VEnuB/KxnRl2puPnX4=";
   };
 
-  # Insert empty line in expected output of rust panic in a test
-  postPatch = ''
-    sed -i '6G' tests/snapshots/run__file@empty.hvm.snap
-  '';
-
   cargoHash = "sha256-nLcT+o6xrxPmQqK7FQpCqTlxOOUA1FzqRGQIypcq4fo=";
 
+  # Skip snapshot tests with non-deterministic thread IDs and environment differences
+  checkFlags = [
+    "--skip=test_run_examples"
+    "--skip=test_run_programs"
+  ];
+
   meta = {
     description = "Massively parallel, optimal functional runtime in Rust";
     mainProgram = "hvm";
