From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] postgresqlTestHook: use __structuredAttrs instead of passAsFile
Date: Fri, 01 May 2026 11:39:36 +0000
Message-ID: <515386.patch.8271ddc8cea5@nixpkgs.nixlore.dev>
In-Reply-To: <515386@nixpkgs.nixlore.dev>
References: <515386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515386/commits/8271ddc8cea59f40ee955bb1b9c56db48c9fe883
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postgresqlTestHook/test.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/postgresqlTestHook/test.nix b/pkgs/by-name/po/postgresqlTestHook/test.nix
index 44650bc60eca..eb2799d7ea98 100644
--- a/pkgs/by-name/po/postgresqlTestHook/test.nix
+++ b/pkgs/by-name/po/postgresqlTestHook/test.nix
@@ -10,7 +10,6 @@ stdenv.mkDerivation {
   nativeCheckInputs = [ postgresql ];
   dontUnpack = true;
   doCheck = true;
-  passAsFile = [ "sql" ];
   sql = ''
     CREATE TABLE hello (
       message text
@@ -23,6 +22,8 @@ stdenv.mkDerivation {
   '';
   checkPhase = ''
     runHook preCheck
+    sqlPath=$TMPDIR/test.sql
+    printf "%s" "$sql" > $sqlPath
     psql <$sqlPath | grep 'it worked'
     TEST_RAN=1
     runHook postCheck
@@ -31,4 +32,5 @@ stdenv.mkDerivation {
     [[ $TEST_RAN == 1 && $TEST_POST_HOOK_RAN == 1 ]]
     touch $out
   '';
+  __structuredAttrs = true;
 }
