From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fittrackee: disable test that throws an exception deliberately
Date: Tue, 06 Oct 2026 01:18:29 +0000
Message-ID: <570694.patch.f731fe5851b0@nixpkgs.nixlore.dev>
In-Reply-To: <570694@nixpkgs.nixlore.dev>
References: <570694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570694/commits/f731fe5851b08707440afd8503d2ad842e155353
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fittrackee/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/fi/fittrackee/package.nix b/pkgs/by-name/fi/fittrackee/package.nix
index b955670010c1..1ca562a94cbf 100644
--- a/pkgs/by-name/fi/fittrackee/package.nix
+++ b/pkgs/by-name/fi/fittrackee/package.nix
@@ -106,6 +106,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "fittrackee"
   ];
 
+  disabledTests = [
+    # Raises the error but it's not captured by the test
+    "test_it_raises_error_when_token_body_is_invalid"
+  ];
+
   postgresqlTestSetupPost = ''
     echo "CREATE EXTENSION postgis; CREATE EXTENSION postgis_topology;" | PGUSER=postgres psql test_db
     export DATABASE_TEST_URL=postgresql://$PGUSER/$PGDATABASE?host=$PGHOST
