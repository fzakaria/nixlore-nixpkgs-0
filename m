From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] postgresqlTestExtension: use __structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 11:39:34 +0000
Message-ID: <515386.patch.3e0f110c5276@nixpkgs.nixlore.dev>
In-Reply-To: <515386@nixpkgs.nixlore.dev>
References: <515386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515386/commits/3e0f110c5276f4e4aa4a2cca043e43f7d02ddb1d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/postgresqlTestExtension.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/postgresqlTestExtension.nix b/pkgs/servers/sql/postgresql/postgresqlTestExtension.nix
index 0143ce3150ef..734e7b4e3f90 100644
--- a/pkgs/servers/sql/postgresql/postgresqlTestExtension.nix
+++ b/pkgs/servers/sql/postgresql/postgresqlTestExtension.nix
@@ -22,7 +22,6 @@ stdenvNoCC.mkDerivation (
       (postgresql.withPackages (ps: [ finalPackage ] ++ (map (p: ps."${p}") withPackages)))
     ];
     postgresqlTestUserOptions = "LOGIN SUPERUSER";
-    passAsFile = [ "sql" ];
     sql =
       sql
       + lib.concatMapStrings (
@@ -39,10 +38,13 @@ stdenvNoCC.mkDerivation (
       ) asserts;
     checkPhase = ''
       runHook preCheck
+      sqlPath=$TMPDIR/test.sql
+      printf "%s" "$sql" > $sqlPath
       psql -a -v ON_ERROR_STOP=1 -f "$sqlPath"
       runHook postCheck
     '';
     installPhase = "touch $out";
+    __structuredAttrs = true;
   }
   // lib.removeAttrs extraArgs [
     "asserts"
