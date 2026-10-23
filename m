From: "myypo" <nikirsmcgl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql19Packages.pgx_ulid: mark broken
Date: Fri, 23 Oct 2026 14:07:27 +0000
Message-ID: <577886.patch.2bee36d138c2@nixpkgs.nixlore.dev>
In-Reply-To: <577886@nixpkgs.nixlore.dev>
References: <577886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577886/commits/2bee36d138c2131dccdb5a41b0bb3a4e0c725093
X-GitHub-Login: myypo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgx_ulid.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
index 9de14b0f0e4f..5fb8842914c2 100644
--- a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
@@ -37,6 +37,10 @@ buildPgrxExtension (finalAttrs: {
   };
 
   meta = {
+    # Upstream does not support PostgreSQL 19 yet
+    broken = lib.warnIf (
+      finalAttrs.version != "0.2.3"
+    ) "Is postgresql19Packages.pgx_ulid still broken?" (lib.versionAtLeast postgresql.version "19");
     description = "ULID Postgres extension written in Rust";
     homepage = "https://github.com/pksunkara/pgx_ulid";
     changelog = "https://github.com/pksunkara/pgx_ulid/blob/v${finalAttrs.version}/CHANGELOG.md";
