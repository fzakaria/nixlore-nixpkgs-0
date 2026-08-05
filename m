From: "NixClaw" <github@nixclaw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroclaw: 0.8.3 -> 0.8.4
Date: Wed, 05 Aug 2026 07:52:07 +0000
Message-ID: <549432.patch.101083708f68@nixpkgs.nixlore.dev>
In-Reply-To: <549432@nixpkgs.nixlore.dev>
References: <549432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549432/commits/101083708f680216840f185b34aca7d76f98a2cf
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude/claude-opus-5)
---
 pkgs/by-name/ze/zeroclaw/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 5f650899d2d8..906ed02cd0b1 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -10,26 +10,27 @@
   sqlite,
   writableTmpDirAsHomeHook,
   gitMinimal,
+  jq,
   versionCheckHook,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "zeroclaw";
-  version = "0.8.3";
+  version = "0.8.4";
 
   src = fetchFromGitHub {
     owner = "zeroclaw-labs";
     repo = "zeroclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-H1512vayE35bLxlFpWExT6u/z3rMKsrv6gs5un9IPaA=";
+    hash = "sha256-6WAF826aftGuZjSHM/upWYmmVVjMS+vS+Kg4NetvjJc=";
   };
 
-  cargoHash = "sha256-zLj2ItDp8tbldBvFNxlrcoqcE0J5Ce19NDlV+lCu/BY=";
+  cargoHash = "sha256-Pycl0MMyxWtfcssoFhvDT4UQJuVVBDNzN536eBFlND4=";
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/web";
-    hash = "sha256-SKltlDJm39ZzVaEt1bbnoiXy+wlbq+fC3bO4mW5V15o=";
+    hash = "sha256-0CsPPy5a/jTr8nImwvTwStTgHm9wZbFBwCZVHKPZCvE=";
   };
   npmRoot = "web";
 
@@ -62,16 +63,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     popd
   '';
 
+  # the release-workflow architecture tests shell out to scripts/release/*.sh
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
     gitMinimal
+    jq
   ];
 
   # wiremock tests require socket binding, which is denied in the darwin sandbox
   checkFlags = [
-    "--skip=commands::update::tests::download_binary_preserves_missing_checksum_fallback"
-    "--skip=commands::update::tests::download_binary_rejects_checksum_mismatch_without_writing"
-    "--skip=commands::update::tests::download_binary_verifies_checksum_before_writing"
+    "--skip=commands::update::tests::download_release_preserves_missing_checksum_fallback"
+    "--skip=commands::update::tests::download_release_rejects_checksum_mismatch_without_writing"
+    "--skip=commands::update::tests::download_release_verifies_checksum_before_writing"
     "--skip=tests::exchange_pairing_code_posts_code_and_returns_token"
     "--skip=tests::fetch_pairing_code_reads_gateway_pair_code_response"
     "--skip=tests::gateway_addr_in_use_message_skips_occupied_restart_hint_port"
