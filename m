From: "Samuel Cobb" <sjcobb2003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgactive: add broken package meta
Date: Wed, 18 Nov 2026 23:01:10 +0000
Message-ID: <590143.patch.90fd9c9804e2@nixpkgs.nixlore.dev>
In-Reply-To: <590143@nixpkgs.nixlore.dev>
References: <590143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590143/commits/90fd9c9804e2b17b4318ec59050e860666693b59
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgactive.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
index b2172b497a4f..6f7b3cd2af56 100644
--- a/pkgs/servers/sql/postgresql/ext/pgactive.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgactive.nix
@@ -45,6 +45,9 @@ postgresqlBuildExtension (finalAttrs: {
   };
 
   meta = {
+    broken =
+      lib.versionOlder finalAttrs.version "2.1.10"
+      && lib.versionAtLeast (lib.versions.major postgresql.version) "19";
     description = "Active-active Replication Extension for PostgreSQL";
     homepage = "https://github.com/aws/pgactive";
     changelog = "https://github.com/aws/pgactive/releases/tag/v${finalAttrs.version}";
