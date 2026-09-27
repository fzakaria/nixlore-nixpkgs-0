From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.pg_graphql: 1.6.1 -> 1.6.2
Date: Sun, 27 Sep 2026 20:50:32 +0000
Message-ID: <567639.patch.bdce85a99fdc@nixpkgs.nixlore.dev>
In-Reply-To: <567639@nixpkgs.nixlore.dev>
References: <567639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567639/commits/bdce85a99fdc9c972a21c29685029c546ac0d275
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/ext/pg_graphql.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
index 485e8ccb9947..7481ce199aa8 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_graphql.nix
@@ -1,6 +1,6 @@
 {
   buildPgrxExtension,
-  cargo-pgrx_0_16_1,
+  cargo-pgrx_0_19_0,
   fetchFromGitHub,
   lib,
   nix-update-script,
@@ -8,19 +8,19 @@
 }:
 buildPgrxExtension (finalAttrs: {
   inherit postgresql;
-  cargo-pgrx = cargo-pgrx_0_16_1;
+  cargo-pgrx = cargo-pgrx_0_19_0;
 
   pname = "pg_graphql";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "supabase";
     repo = "pg_graphql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DOmxdLuYlRoQRprN4tni6JyXZ3nWaEqVQU0DNSYRYTc=";
+    hash = "sha256-/qpAfou/shsLKyUmJsya/Zph9nhdtQwXOcXpqmsOnIw=";
   };
 
-  cargoHash = "sha256-pgwx8Axctd37J79nUTbCGp6g2PGiHdgt99pMqGGLmyA=";
+  cargoHash = "sha256-j22VUErDuNePK3Ut5bPDnSGpOpC+wSqqM/kJD+fASyQ=";
 
   # pgrx tests try to install the extension into postgresql nix store
   doCheck = false;
