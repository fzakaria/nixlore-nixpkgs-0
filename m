From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] irrd: set to pytest-asyncio_0
Date: Sat, 27 Sep 2025 08:18:04 +0000
Message-ID: <446574.patch.7bd2f81a1505@nixpkgs.nixlore.dev>
In-Reply-To: <446574@nixpkgs.nixlore.dev>
References: <446574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446574/commits/7bd2f81a1505e562c520032691b6bc08bc817f87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irrd/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
index aa2c1522b5eb..92d58918c001 100644
--- a/pkgs/by-name/ir/irrd/package.nix
+++ b/pkgs/by-name/ir/irrd/package.nix
@@ -69,7 +69,7 @@ py.pkgs.buildPythonPackage rec {
     postgresqlTestHook
   ]
   ++ (with py.pkgs; [
-    pytest-asyncio
+    pytest-asyncio_0
     pytest-freezegun
     pytestCheckHook
     smtpdfix
@@ -142,12 +142,17 @@ py.pkgs.buildPythonPackage rec {
     kill $REDIS_PID
   '';
 
-  # skip tests that require internet access
   disabledTests = [
+    # Skip tests that require internet access
     "test_020_dash_o_noop"
     "test_050_non_json_response"
   ];
 
+  disabledTestPaths = [
+    # Doesn't work with later pytest releases
+    "irrd/server/whois/tests/test_query_response.py"
+  ];
+
   meta = {
     changelog = "https://irrd.readthedocs.io/en/v${version}/releases/";
     description = "Internet Routing Registry database server, processing IRR objects in the RPSL format";
