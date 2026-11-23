From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql19Packages.repmgr: fix build
Date: Mon, 23 Nov 2026 20:11:10 +0000
Message-ID: <592245.patch.05dc035fa97f@nixpkgs.nixlore.dev>
In-Reply-To: <592245@nixpkgs.nixlore.dev>
References: <592245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592245/commits/05dc035fa97f1b43c389856f6282ecb7ceb19004
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/repmgr.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
index 4369bd6b958a..43eec836a316 100644
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ b/pkgs/servers/sql/postgresql/ext/repmgr.nix
@@ -26,6 +26,9 @@ postgresqlBuildExtension (finalAttrs: {
     json_c
   ];
 
+  # Remove when https://github.com/EnterpriseDB/repmgr/issues/916 is solved.
+  env.NIX_CFLAGS_COMPILE = "-std=gnu11";
+
   meta = {
     homepage = "https://repmgr.org/";
     description = "Replication manager for PostgreSQL cluster";
