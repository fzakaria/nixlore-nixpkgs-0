From: "Daniel Beecham" <daniel@beecham.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_textsearch: fix broken test
Date: Thu, 04 Jun 2026 13:25:35 +0000
Message-ID: <527971.patch.88477c7ba4eb@nixpkgs.nixlore.dev>
In-Reply-To: <527971@nixpkgs.nixlore.dev>
References: <527971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527971/commits/88477c7ba4eb37bccec8e9a9c4b8ce527e807784
X-GitHub-Login: dbeecham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_textsearch.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
index 1ca972d4d9d1..f9fdc3e25c40 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
@@ -31,10 +31,11 @@ postgresqlBuildExtension (finalAttrs: {
         ('PostgreSQL is a powerful, open source object-relational database system');
       CREATE INDEX documents_content_bm25_idx ON documents USING bm25(content) WITH (text_config='english');
     '';
+
     asserts = [
       {
-        query = "SELECT count(*) FROM documents ORDER BY content <@> 'nix' LIMIT 10";
-        expected = "2";
+        query = "SELECT content FROM documents ORDER BY content <@> 'NixOS' LIMIT 1";
+        expected = "'NixOS provides declarative configuration and reproducible system builds with the Nix package manager'";
         description = "BM25 index can be queried successfully.";
       }
     ];
