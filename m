From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.google-cloud-spanner: disable broken tests
Date: Wed, 04 Nov 2026 20:38:40 +0000
Message-ID: <583315.patch.c6d9d33d8ac5@nixpkgs.nixlore.dev>
In-Reply-To: <583315@nixpkgs.nixlore.dev>
References: <583315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583315/commits/c6d9d33d8ac5bba4c19621b7279a59a446e18fa7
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
