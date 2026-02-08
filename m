From: =?utf-8?q?Micha=C5=82_K=C5=82eczek?= <michal@kleczek.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_background: 1.5 -> 1.6
Date: Sun, 08 Feb 2026 15:54:00 +0000
Message-ID: <488382.patch.03820bb27ee1@nixpkgs.nixlore.dev>
In-Reply-To: <488382@nixpkgs.nixlore.dev>
References: <488382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488382/commits/03820bb27ee1510438a98c39f1f6fe7fa251d729
X-GitHub-Login: mkleczek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release 1.6 of  https://github.com/vibhorkum/pg_background brings several improvements among which one of the most important is fixing race condition in detach.
See release notes: https://github.com/vibhorkum/pg_background/releases/tag/v1.6
---
 pkgs/servers/sql/postgresql/ext/pg_background.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_background.nix b/pkgs/servers/sql/postgresql/ext/pg_background.nix
index 0c1379331b05..75b96ebeac4c 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_background.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_background.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_background";
-  version = "1.5";
+  version = "1.6";
 
   src = fetchFromGitHub {
     owner = "vibhorkum";
     repo = "pg_background";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9fW5wHdo9r5fLwU8zN2EEVSWxa+7q2qMjPpMo6iCavg=";
+    hash = "sha256-RA4ZI3BmtbwIGX9Gc+QSxh9lNj5jLVZY5RtPgbt7cTM=";
   };
 
   buildInputs = postgresql.buildInputs;
