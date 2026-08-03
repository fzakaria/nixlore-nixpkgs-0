From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.timescaledb_toolkit: 1.23.0 -> 1.28.0
Date: Mon, 03 Aug 2026 23:38:07 +0000
Message-ID: <548969.patch.e03ede58175a@nixpkgs.nixlore.dev>
In-Reply-To: <548969@nixpkgs.nixlore.dev>
References: <548969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548969/commits/e03ede58175a11dd05c1f240a3b3c98b0fb5cedb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/sql/postgresql/ext/timescaledb_toolkit.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
index ab8e756cc50a..7bd5e3b46a29 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb_toolkit.nix
@@ -12,16 +12,16 @@ buildPgrxExtension (finalAttrs: {
   cargo-pgrx = cargo-pgrx_0_18_0;
 
   pname = "timescaledb_toolkit";
-  version = "1.23.0";
+  version = "1.28.0";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "timescaledb-toolkit";
     tag = finalAttrs.version;
-    hash = "sha256-we2w2rYGRC9Did9oocgCWbIUxb8a/g0BlCHXQUe1f8I=";
+    hash = "sha256-Mg6yZeRvbqrMvVnctxLrTAmbNdMEp7MdU0B0bEfe5J4=";
   };
 
-  cargoHash = "sha256-R6daWAQssopVps+IqF94dGBcZMC/u1J4eEg6WouAwOo=";
+  cargoHash = "sha256-uoJihIiFA4ldSLtbnNNwXAhni3/cjq4nG7ihPGwnyvg=";
   buildAndTestSubdir = "extension";
 
   postInstall = ''
@@ -43,10 +43,10 @@ buildPgrxExtension (finalAttrs: {
     platforms = postgresql.meta.platforms;
     license = lib.licenses.tsl;
     broken =
-      lib.versionOlder postgresql.version "15"
+      lib.versionOlder postgresql.version "16"
       ||
         # Check after next package update.
-        lib.warnIf (finalAttrs.version != "1.23.0")
+        lib.warnIf (finalAttrs.version != "1.28.0")
           "Is postgresql19Packages.timescaledb_toolkit still broken?"
           (lib.versionAtLeast postgresql.version "19");
   };
