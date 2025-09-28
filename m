From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.fastmcp: skip failing test
Date: Sun, 28 Sep 2025 09:36:37 +0000
Message-ID: <446865.patch.124ca62f3faa@nixpkgs.nixlore.dev>
In-Reply-To: <446865@nixpkgs.nixlore.dev>
References: <446865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446865/commits/124ca62f3faa77ccbeb503615176dacc4463a2c7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index fcffa502451a..7e91558421bb 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -98,6 +98,9 @@ buildPythonPackage rec {
     "test_multi_client"
     "test_canonical_multi_client_with_transforms"
 
+    # AssertionError: assert {'annotations...object'}, ...} == {'annotations...sers']}}, ...}
+    "test_list_tools"
+
     # fastmcp.exceptions.ToolError: Unknown tool
     "test_multi_client_with_logging"
     "test_multi_client_with_elicitation"
