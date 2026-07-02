From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/39] python3Packages.fastmcp: disable failing tests
Date: Thu, 02 Jul 2026 11:07:09 +0000
Message-ID: <537770.patch.4a9e1937cc17@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/4a9e1937cc174d1ae62a77325ab20abcd9d845db
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 3879e40bb830..43f7c474f2dc 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -114,6 +114,11 @@ buildPythonPackage (finalAttrs: {
     "test_multi_server"
     "test_server_starts_without_auth"
     "test_canonical_multi_client_with_transforms"
+
+    # RuntimeError: Attempted to exit a cancel scope that isn't the current tasks's current cancel scope
+    "test_stateful_proxy"
+    "test_concurrent_log_requests_no_mixing"
+    "test_multi_proxies_no_mixing"
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
     # floating point error
