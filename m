From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clickhouse-connect: fix checks (pandas, skip HTTP client tests)
Date: Fri, 24 Apr 2026 04:24:26 +0000
Message-ID: <512984.patch.eaab6245f660@nixpkgs.nixlore.dev>
In-Reply-To: <512984@nixpkgs.nixlore.dev>
References: <512984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512984/commits/eaab6245f6603995b38889243bbd3a8aca0f5dea
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-connect/default.nix           | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clickhouse-connect/default.nix b/pkgs/development/python-modules/clickhouse-connect/default.nix
index cbd64f2de076..f02d062d2a46 100644
--- a/pkgs/development/python-modules/clickhouse-connect/default.nix
+++ b/pkgs/development/python-modules/clickhouse-connect/default.nix
@@ -52,11 +52,13 @@ buildPythonPackage rec {
     pytest-dotenv
   ]
   ++ optional-dependencies.sqlalchemy
-  ++ optional-dependencies.numpy;
+  ++ optional-dependencies.numpy
+  ++ optional-dependencies.pandas;
 
-  # these tests require a running clickhouse instance
+  # These tests require a running ClickHouse instance or a reachable HTTP endpoint.
   disabledTestPaths = [
     "tests/integration_tests"
+    "tests/unit_tests/test_driver/test_httpclient.py"
   ];
 
   pythonImportsCheck = [
