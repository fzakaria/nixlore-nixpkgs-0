From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-spanner: disable failing async tests
Date: Wed, 04 Nov 2026 19:18:46 +0000
Message-ID: <583293.patch.28174b7289c8@nixpkgs.nixlore.dev>
In-Reply-To: <583293@nixpkgs.nixlore.dev>
References: <583293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583293/commits/28174b7289c8d4b65cfbf5395d5e7d38effc8b26
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-spanner/default.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-spanner/default.nix b/pkgs/development/python-modules/google-cloud-spanner/default.nix
index 3c5dcc432347..1be819d9dd98 100644
--- a/pkgs/development/python-modules/google-cloud-spanner/default.nix
+++ b/pkgs/development/python-modules/google-cloud-spanner/default.nix
@@ -125,6 +125,10 @@ buildPythonPackage (finalAttrs: {
     "tests/unit/spanner_dbapi/test_connection.py"
     "tests/unit/spanner_dbapi/test_cursor.py"
     "samples/samples/"
+    # RuntimeError: There is no current event loop in thread 'MainThread'.
+    "tests/unit/gapic/spanner_admin_database_v1/test_database_admin.py"
+    "tests/unit/gapic/spanner_admin_instance_v1/test_instance_admin.py"
+    "tests/unit/gapic/spanner_v1/test_spanner.py"
   ];
 
   pythonImportsCheck = [
