From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.fastmcp: disable failing tests"
Date: Fri, 30 Oct 2026 03:35:04 +0000
Message-ID: <580797.patch.5c7a5e2cdc65@nixpkgs.nixlore.dev>
In-Reply-To: <580797@nixpkgs.nixlore.dev>
References: <580797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580797/commits/5c7a5e2cdc65289a703929551f7165d751365bee
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 4a9e1937cc174d1ae62a77325ab20abcd9d845db.

These test failures were addressed upstream in:
https://github.com/PrefectHQ/fastmcp/pull/4363
---
 pkgs/development/python-modules/fastmcp/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index a41476c5a889..72e8cad889ec 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -142,11 +142,6 @@ buildPythonPackage (finalAttrs: {
     "test_rate_limiting_recovery_over_time"
     "test_rate_limiting_with_different_operations"
     "test_timeout"
-
-    # RuntimeError: Attempted to exit a cancel scope that isn't the current tasks's current cancel scope
-    "test_stateful_proxy"
-    "test_concurrent_log_requests_no_mixing"
-    "test_multi_proxies_no_mixing"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # floating point error
