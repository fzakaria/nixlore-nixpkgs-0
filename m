From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfspeedtest: fix build on darwin
Date: Thu, 28 May 2026 12:17:28 +0000
Message-ID: <525193.patch.bdec0b7d1684@nixpkgs.nixlore.dev>
In-Reply-To: <525193@nixpkgs.nixlore.dev>
References: <525193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525193/commits/bdec0b7d1684ea6b9ff89996dff025c26abe090f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfspeedtest/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cf/cfspeedtest/package.nix b/pkgs/by-name/cf/cfspeedtest/package.nix
index 90c4f1ef2edd..17a7e90df2e3 100644
--- a/pkgs/by-name/cf/cfspeedtest/package.nix
+++ b/pkgs/by-name/cf/cfspeedtest/package.nix
@@ -31,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # require internet access
   checkFlags = map (t: "--skip=${t}") [
     "speedtest::tests::test_fetch_metadata_integration"
+    "speedtest::tests::test_fetch_metadata_ipv6_timeout_error"
     "speedtest::tests::test_run_tests_does_not_retry_non_retryable_4xx"
     "speedtest::tests::test_run_tests_retries_429_and_records_success"
     "speedtest::tests::test_run_tests_retry_delay_resets_after_success"
