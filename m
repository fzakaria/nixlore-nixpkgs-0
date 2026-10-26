From: =?utf-8?q?Jo=C3=A3o_Santos_Reis?= <joao.reis@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.clickhouse-sqlalchemy: replace nix-update-script with unstableGitUpdater
Date: Mon, 26 Oct 2026 10:49:01 +0000
Message-ID: <579175.patch.83a8978241d3@nixpkgs.nixlore.dev>
In-Reply-To: <579175@nixpkgs.nixlore.dev>
References: <579175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579175/commits/83a8978241d342ee190c277d8dd3e12a28c77b22
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/clickhouse-sqlalchemy/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
index debf90437c81..f86149f398b4 100644
--- a/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
+++ b/pkgs/development/python-modules/clickhouse-sqlalchemy/default.nix
@@ -7,7 +7,7 @@
   requests,
   asynch,
   clickhouse-driver,
-  nix-update-script,
+  unstableGitUpdater,
   nixosTests,
 }:
 
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     tests = {
       inherit (nixosTests) clickhouse-sqlalchemy;
     };
-    updateScript = nix-update-script { };
+    updateScript = unstableGitUpdater { };
   };
 
   meta = {
