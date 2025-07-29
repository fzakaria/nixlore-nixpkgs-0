From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.pg_hll: fix build on pg18
Date: Tue, 29 Jul 2025 14:35:06 +0000
Message-ID: <429371.patch.794d42236331@nixpkgs.nixlore.dev>
In-Reply-To: <429371@nixpkgs.nixlore.dev>
References: <429371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429371/commits/794d422363312f6c6d5b09cef76a98d7e6bfee81
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PostgreSQL 18 adds the -Wmissing-variable-declarations flag by default,
which makes this build fail. Ignoring this warning allows the build to
succeed.
---
 pkgs/servers/sql/postgresql/ext/pg_hll.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_hll.nix b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
index e63191a4a85f..bd3bd7bcdb09 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_hll.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_hll.nix
@@ -16,6 +16,9 @@ postgresqlBuildExtension (finalAttrs: {
     hash = "sha256-Latdxph1Ura8yKEokEjalJ+/GY+pAKOT3GXjuLprj6c=";
   };
 
+  # https://github.com/citusdata/postgresql-hll/issues/166#issuecomment-3165489050
+  NIX_CFLAGS_COMPILE = "-Wno-error=missing-variable-declarations";
+
   meta = {
     description = "HyperLogLog for PostgreSQL";
     homepage = "https://github.com/citusdata/postgresql-hll";
