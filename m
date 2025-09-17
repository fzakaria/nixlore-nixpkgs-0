From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sql-studio: 0.1.35 -> 0.1.45
Date: Wed, 17 Sep 2025 17:45:16 +0000
Message-ID: <443815.patch.fb092b715ace@nixpkgs.nixlore.dev>
In-Reply-To: <443815@nixpkgs.nixlore.dev>
References: <443815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443815/commits/fb092b715ace69fd6ab335a82d97f5f882984c64
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frectonz/sql-studio/compare/0.1.35...0.1.45
---
 pkgs/by-name/sq/sql-studio/package.nix | 33 +++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sq/sql-studio/package.nix b/pkgs/by-name/sq/sql-studio/package.nix
index 49a76b5a1b4f..74194341cb8d 100644
--- a/pkgs/by-name/sq/sql-studio/package.nix
+++ b/pkgs/by-name/sq/sql-studio/package.nix
@@ -3,37 +3,58 @@
   rustPlatform,
   buildNpmPackage,
   fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
 }:
 let
   pname = "sql-studio";
-  version = "0.1.35";
+  version = "0.1.45";
 
   src = fetchFromGitHub {
     owner = "frectonz";
     repo = "sql-studio";
-    rev = version;
-    hash = "sha256-ZWGV4DYf+85LIGVDc8hcWSEJsM6UisuCB2Wd2kiw/sk=";
+    tag = version;
+    hash = "sha256-LAPJPYHCIBRrnz03s3VhFaVfmGAoIj1UrsY+u2/FaRQ=";
   };
 
   ui = buildNpmPackage {
+    pname = "sql-studio-ui";
     inherit version src;
-    pname = "${pname}-ui";
-    npmDepsHash = "sha256-NCq8RuaC+dO6Zbgl1ucJxhJrVZ69Va3b2/gYn4fThAw=";
+    npmDepsHash = "sha256-RVVCmlfembWI+MLxt+96V2Xmczkscuw79aNPWtYlGG8=";
     sourceRoot = "${src.name}/ui";
     installPhase = ''
+      runHook preInstall
+
       cp -pr --reflink=auto -- dist "$out/"
+
+      runHook postInstall
     '';
   };
 in
 rustPlatform.buildRustPackage {
   inherit pname version src;
 
-  cargoHash = "sha256-rWG5iPXiG7kCf0yLAqcQi8AM3qv/WTUiY4cVrjpUc/Y=";
+  cargoHash = "sha256-Dtstp9xEWGau+OJ6471gCEC5eWneiPj03pBMxYBr7DI=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
 
   preBuild = ''
     cp -pr --reflink=auto -- ${ui} ui/dist
   '';
 
+  passthru = {
+    inherit ui;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--subpackage"
+        "ui"
+      ];
+    };
+  };
+
   meta = {
     description = "SQL Database Explorer [SQLite, libSQL, PostgreSQL, MySQL/MariaDB, ClickHouse, Microsoft SQL Server]";
     homepage = "https://github.com/frectonz/sql-studio";
