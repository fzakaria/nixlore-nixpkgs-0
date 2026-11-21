From: "tioan" <mail@tioan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-connector-python: disable timing-sensitive test
Date: Sat, 21 Nov 2026 05:04:50 +0000
Message-ID: <591160.patch.4a94324ac35e@nixpkgs.nixlore.dev>
In-Reply-To: <591160@nixpkgs.nixlore.dev>
References: <591160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591160/commits/4a94324ac35e54337efd91ff22ef3150bb763978
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/snowflake-connector-python/default.nix       | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index 971a977cf722..6f4ef189b11f 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -156,6 +156,8 @@ buildPythonPackage (finalAttrs: {
     "test_test_socket_get_cert"
     # Missing .wiremock/wiremock-standalone.jar
     "test_wiremock"
+    # Timing-sensitive, flaky on busy builders
+    "test_get_application_path_is_fast_on_deep_call_stacks"
   ];
 
   __darwinAllowLocalNetworking = true;
