From: "maxbronnikov10" <bronnikovmr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] postgresqlPackages.pg_local_cache: 3.1.0 -> 3.1.1
Date: Sat, 10 Oct 2026 00:06:43 +0000
Message-ID: <572290.patch.27253424efcc@nixpkgs.nixlore.dev>
In-Reply-To: <572290@nixpkgs.nixlore.dev>
References: <572290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572290/commits/27253424efcc2606a41266d7cb11fa8bb07bd11b
X-GitHub-Login: maxbronnikov10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 4)
---
 pkgs/servers/sql/postgresql/ext/pg_local_cache.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix b/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
index 9307e5ef76fe..086fe2b8862c 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_local_cache.nix
@@ -9,13 +9,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_local_cache";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "profundium";
     repo = "pg_local_cache";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TZP9BtDUDMCQEUuttBu7PzgPL8rxc3hJQ+KfFwdM0yk=";
+    hash = "sha256-3SqA//cBFwNd67krc57gFGZQ0k2W4qN9QmUAnCFW4Bc=";
   };
 
   buildInputs = [ openssl ];
@@ -78,8 +78,5 @@ postgresqlBuildExtension (finalAttrs: {
     maintainers = with lib.maintainers; [ maxbronnikov10 ];
     platforms = postgresql.meta.platforms;
     license = lib.licenses.mit;
-    broken =
-      lib.warnIf (finalAttrs.version != "3.1.0") "Is postgresql19Packages.pg_local_cache still broken?"
-        (lib.versionAtLeast postgresql.version "19");
   };
 })
