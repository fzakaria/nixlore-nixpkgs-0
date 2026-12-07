From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cc-switch-cli: skip time-of-day flaky daily-buckets test
Date: Mon, 07 Dec 2026 18:46:16 +0000
Message-ID: <598884.patch.7b9de129da6d@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884/commits/7b9de129da6d092098458e67683dde178ce61380
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test inserts a yesterday row at now - 26h, which lands on
today - 2 when run between 00:00 and 02:00 local time. Drop the
skip once SaladDay/cc-switch-cli#611 or equivalent is merged
and released.
---
 pkgs/by-name/cc/cc-switch-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
index 210c6abd9240..3e73f68b9ea1 100644
--- a/pkgs/by-name/cc/cc-switch-cli/package.nix
+++ b/pkgs/by-name/cc/cc-switch-cli/package.nix
@@ -84,6 +84,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     # flaky: concurrency bug depends on the builder cores
     "--skip=parser_results_are_delivered_in_completion_order"
+
+    # flaky: now - 26h lands on today - 2 when run between 00:00 and
+    # 02:00 local time, leaving the yesterday bucket empty
+    # drop once https://github.com/SaladDay/cc-switch-cli/pull/611
+    # (or an equivalent fix) is merged and released
+    "--skip=daily_model_buckets_match_usage_detail_source_and_ignore_rollups"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # darwin: /tmp is a symlink to /private/tmp, so init fails on the
