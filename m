From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stellar-core: fix PostgreSQL check on Hydra
Date: Tue, 02 Jun 2026 03:01:57 +0000
Message-ID: <526960.patch.5dcb31c19ac7@nixpkgs.nixlore.dev>
In-Reply-To: <526960@nixpkgs.nixlore.dev>
References: <526960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526960/commits/5dcb31c19ac763901c0689db9254e3045030ff57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e41f7b8d79df8de66b994014d59930ffdfe1a2a)
---
 pkgs/by-name/st/stellar-core/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
index 95c12b74233c..72d45fb2346d 100644
--- a/pkgs/by-name/st/stellar-core/package.nix
+++ b/pkgs/by-name/st/stellar-core/package.nix
@@ -129,10 +129,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  postgresqlTestUserOptions = "LOGIN CREATEDB";
+  postgresqlTestUserOptions = "LOGIN SUPERUSER";
 
   postgresqlTestSetupPost = ''
-    for database in $(seq 0 15); do
+    for database in $(seq 0 3); do
       createdb "test$database"
     done
   '';
