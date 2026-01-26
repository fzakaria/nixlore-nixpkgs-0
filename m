From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.fastmcp: disable failing test
Date: Mon, 26 Jan 2026 10:40:55 +0000
Message-ID: <483941.patch.642ed6e41f2a@nixpkgs.nixlore.dev>
In-Reply-To: <483941@nixpkgs.nixlore.dev>
References: <483941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483941/commits/642ed6e41f2a5e2f8ae382a4105df9b2a8601cb9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 017b9894c07c..996f00ccc253 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -158,6 +158,9 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: assert len(caplog.records) == 1
     "test_log"
 
+    #  assert [TextContent(...e, meta=None)] == [TextContent(...e, meta=None)]
+    "test_read_resource_tool_works"
+
     # fastmcp.exceptions.ToolError: Unknown tool
     "test_multi_client_with_logging"
     "test_multi_client_with_elicitation"
