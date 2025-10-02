From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_tle: 1.5.1 -> 1.5.2
Date: Thu, 02 Oct 2025 06:53:07 +0000
Message-ID: <447922.patch.cd080abe76bd@nixpkgs.nixlore.dev>
In-Reply-To: <447922@nixpkgs.nixlore.dev>
References: <447922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447922/commits/cd080abe76bd44ae4d38b0cefc57497581e6f6e8
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unbreaks PG18 build.
---
 pkgs/servers/sql/postgresql/ext/pg_tle.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_tle.nix b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
index ea1fbcbcfe4c..4c15dc74c2e2 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_tle.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
@@ -7,23 +7,18 @@
 
 postgresqlBuildExtension rec {
   pname = "pg_tle";
-  version = "1.5.1";
+  version = "1.5.2";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "pg_tle";
     tag = "v${version}";
-    hash = "sha256-Z0x+66OmtD4jOdgpjjIj5OfLitcrvAssRBS7Y2dBfOk=";
+    hash = "sha256-DB7aPSgW2/cjDWwXsFiEfJ5xhlHnhtII0quxtgwZg5c=";
   };
 
   buildInputs = postgresql.buildInputs;
 
   meta = {
-    # PostgreSQL 18 support issue upstream: https://github.com/aws/pg_tle/issues/302
-    # Check after next package update.
-    broken = lib.warnIf (version != "1.5.1") "Is postgresql18Packages.pg_tle still broken?" (
-      lib.versionAtLeast postgresql.version "18"
-    );
     description = "Framework for building trusted language extensions for PostgreSQL";
     homepage = "https://github.com/aws/pg_tle";
     changelog = "https://github.com/aws/pg_tle/releases/tag/v${version}";
