From: "Marcos Benevides" <marcos.schonfinkel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.omnigres: fix build
Date: Sun, 02 Nov 2025 18:32:38 +0000
Message-ID: <457872.patch.9d68a0f5dd0a@nixpkgs.nixlore.dev>
In-Reply-To: <457872@nixpkgs.nixlore.dev>
References: <457872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457872/commits/9d68a0f5dd0a2f96bbbe92e027b327ab815b0bc1
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/omnigres.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/sql/postgresql/ext/omnigres.nix b/pkgs/servers/sql/postgresql/ext/omnigres.nix
index f622001c4d18..40b9fa999939 100644
--- a/pkgs/servers/sql/postgresql/ext/omnigres.nix
+++ b/pkgs/servers/sql/postgresql/ext/omnigres.nix
@@ -58,6 +58,7 @@ postgresqlBuildExtension (finalAttrs: {
 
   cmakeFlags = [
     "-DOPENSSL_CONFIGURED=1"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
     "-DPG_CONFIG=${pgWithExtensions.pg_config}/bin/pg_config"
     "-DPostgreSQL_TARGET_EXTENSION_DIR=${placeholder "out"}/share/postgresql/extension/"
     "-DPostgreSQL_TARGET_PACKAGE_LIBRARY_DIR=${placeholder "out"}/lib/"
