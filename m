From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cdxgen: 11.10.0 -> 13.0.1; add ngi team
Date: Mon, 31 Aug 2026 15:14:23 +0000
Message-ID: <558435.patch.81ae260aa0d3@nixpkgs.nixlore.dev>
In-Reply-To: <558435@nixpkgs.nixlore.dev>
References: <558435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558435/commits/81ae260aa0d315ac5be350f22ccc15d52822e42f
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdxgen/package.nix | 42 +++++++++++++-----------------
 1 file changed, 18 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 28229632c32b..f962b51cac5e 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -3,65 +3,58 @@
   fetchFromGitHub,
   lib,
   makeWrapper,
-  node-gyp,
   nodejs,
-  pnpm_10,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  python3,
   stdenv,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cdxgen";
-  version = "11.10.0";
+  version = "13.0.1";
 
   src = fetchFromGitHub {
     owner = "cdxgen";
     repo = "cdxgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RmgR6OfNrZUYFyn36zTHERIHlzszaFqTX8b4Rf2TF/U=";
+    hash = "sha256-wnvAeZprSUDCFO5UXyycrF2cZ+a/E70k5V8CM6IJ0NM=";
   };
 
   nativeBuildInputs = [
     makeWrapper
     nodejs
-    node-gyp # required for sqlite3 bindings
     pnpmConfigHook
-    pnpm_10
-    python3 # required for sqlite3 bindings
+    pnpm_11
   ]
   ++ lib.optional stdenv.hostPlatform.isDarwin cctools.libtool;
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    pnpm = pnpm_10;
-    fetcherVersion = 3;
-    hash = "sha256-o7u/ZZS/5PgOtWd07zO4a01mUWZowUTL+JDJ2442mGc=";
+    pnpm = pnpm_11;
+    fetcherVersion = 4;
+    hash = "sha256-hVa6Um0WkcsI8MwwkqwFwOqESTMzR2Ox9DSmESzEDfQ=";
   };
 
-  buildPhase = ''
-    runHook preBuild
-
-    pushd node_modules/sqlite3
-    node-gyp rebuild
-    popd
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin $out/lib
     cp -r * $out/lib
+
     makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen" --add-flags "$out/lib/bin/cdxgen.js"
-    makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen-evinse" --add-flags "$out/lib/bin/evinse.js"
-    makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen-repl" --add-flags "$out/lib/bin/repl.js"
-    makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen-verify" --add-flags "$out/lib/bin/verify.js"
+
+    for name in audit convert evinse hbom repl sign tracebom validate verify; do
+      makeWrapper ${nodejs}/bin/node "$out/bin/cdxgen-$name" --add-flags "$out/lib/bin/$name.js"
+    done
 
     runHook postInstall
   '';
 
+  preFixup = ''
+    # Remove broken development symlinks
+    find $out -xtype l -print -delete
+  '';
+
   meta = {
     description = "Creates CycloneDX Software Bill-of-Materials (SBOM) for your projects from source and container images";
     mainProgram = "cdxgen";
@@ -70,5 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       quincepie
     ];
+    teams = with lib.teams; [ ngi ];
   };
 })
