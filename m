From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mealie: remove obsolete disabled tests
Date: Fri, 14 Nov 2025 17:09:16 +0000
Message-ID: <461641.patch.f2fe4a8f8fe4@nixpkgs.nixlore.dev>
In-Reply-To: <461641@nixpkgs.nixlore.dev>
References: <461641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461641/commits/f2fe4a8f8fe44cc2b185a83d23987fa35311f77a
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mealie/package.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index d49bc19a7ded..9744e913d3c2 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -128,16 +128,6 @@ pythonpkgs.buildPythonApplication rec {
     "test_pg_connection_url_encode_password"
   ];
 
-  disabledTestPaths = [
-    # KeyError: 'alembic_version'
-    "tests/unit_tests/services_tests/backup_v2_tests/test_backup_v2.py"
-    "tests/unit_tests/services_tests/backup_v2_tests/test_alchemy_exporter.py"
-    # sqlite3.OperationalError: no such table
-    "tests/unit_tests/services_tests/scheduler/tasks/test_create_timeline_events.py"
-    "tests/unit_tests/test_ingredient_parser.py"
-    "tests/unit_tests/test_security.py"
-  ];
-
   passthru = {
     updateScript = nix-update-script { };
     tests = {
