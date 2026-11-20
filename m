From: "Damien Nguyen" <ngn.damien@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duckdb: move static libraries to a static output
Date: Fri, 20 Nov 2026 23:30:15 +0000
Message-ID: <591069.patch.25a2bd090afb@nixpkgs.nixlore.dev>
In-Reply-To: <591069@nixpkgs.nixlore.dev>
References: <591069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591069/commits/25a2bd090afb2f23211143f64047ba80c7beb20d
X-GitHub-Login: Takishima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duckdb/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/du/duckdb/package.nix b/pkgs/by-name/du/duckdb/package.nix
index 5985ccc6f280..1395c453ceb5 100644
--- a/pkgs/by-name/du/duckdb/package.nix
+++ b/pkgs/by-name/du/duckdb/package.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "lib"
     "dev"
+    "static"
   ];
 
   nativeBuildInputs = [
@@ -190,6 +191,11 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postInstallCheck
     '';
 
+  postFixup = ''
+    moveToOutput "lib/*.a" "$static"
+    sed -i "s|$lib/lib/\(lib[[:alnum:]_]*\.a\)|$static/lib/\1|g" "$dev"/lib/cmake/DuckDB/*.cmake
+  '';
+
   passthru.updateScript = ./update.sh;
   passthru.pythonHash = versions.python_hash;
 
