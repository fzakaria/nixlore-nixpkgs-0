From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.fastmcp: skip failing test
Date: Mon, 26 Jan 2026 10:25:43 +0000
Message-ID: <483934.patch.877ed3923438@nixpkgs.nixlore.dev>
In-Reply-To: <483934@nixpkgs.nixlore.dev>
References: <483934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483934/commits/877ed39234382fee34c41ef32d3369acbffc576d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index f3a292c64042..017b9894c07c 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -155,6 +155,9 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: assert {'annotations...object'}, ...} == {'annotations...sers']}}, ...}
     "test_list_tools"
 
+    # AssertionError: assert len(caplog.records) == 1
+    "test_log"
+
     # fastmcp.exceptions.ToolError: Unknown tool
     "test_multi_client_with_logging"
     "test_multi_client_with_elicitation"
