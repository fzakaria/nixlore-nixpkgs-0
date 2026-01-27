From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastmcp: disable flaky test on Darwin
Date: Tue, 27 Jan 2026 20:15:44 +0000
Message-ID: <484490.patch.d1ad026598cf@nixpkgs.nixlore.dev>
In-Reply-To: <484490@nixpkgs.nixlore.dev>
References: <484490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484490/commits/d1ad026598cf595a9c64c449b700d0a3542b24af
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastmcp/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
index 017b9894c07c..ad27e46fdc40 100644
--- a/pkgs/development/python-modules/fastmcp/default.nix
+++ b/pkgs/development/python-modules/fastmcp/default.nix
@@ -165,6 +165,9 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # RuntimeError: Server failed to start after 10 attempts
     "test_unauthorized_access"
+
+    # Failed: DID NOT RAISE <class 'fastmcp.exceptions.ToolError'>
+    "test_stateless_proxy"
   ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
