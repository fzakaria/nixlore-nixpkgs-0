From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: 32.6.10 -> 32.8.0
Date: Fri, 27 Nov 2026 21:48:55 +0000
Message-ID: <594352.patch.e3ee273e4e74@nixpkgs.nixlore.dev>
In-Reply-To: <594352@nixpkgs.nixlore.dev>
References: <594352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594352/commits/e3ee273e4e749baa11d6070769bf1f2b3f63b85e
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio/package.nix | 75 ++++++++++++++++--------------
 1 file changed, 41 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
index fe6ffc5f332e..da8965597bb2 100644
--- a/pkgs/by-name/dr/drawio/package.nix
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -2,55 +2,65 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchzip,
   fetchNpmDeps,
   makeDesktopItem,
   copyDesktopItems,
   npm-lockfile-fix,
   makeWrapper,
-  darwin,
   nodejs,
   electron_44,
   nix-update-script,
 }:
-
+let
+  dist =
+    {
+      x86_64-linux = {
+        hashSrc = "sha256-TRrttSRlVo0behg49KLBYP9axfOxS1K695jdcc9KDXY=";
+        hashCache = "sha256-obm+/CPkBaNO/zIfo+wboGXXvAjTQL4Wxg/Blo2V5Dg=";
+      };
+      aarch64-darwin = {
+        hash = "sha256-2+XN3tC13GTwIy+AgaQ3nPYfzKj5916IcDkaQufSsSc=";
+      };
+    }
+    ."${stdenv.hostPlatform.system}"
+      or (throw "drawio: No source for system: ${stdenv.hostPlatform.system}");
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "drawio";
-  version = "32.6.10";
-
-  src = fetchFromGitHub {
-    owner = "jgraph";
-    repo = "drawio-desktop";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-R8l0yxh7oyrjL/AbPE4xl2iwkM5czjGSIyApsTms1Y8=";
-  };
-
-  # `@electron/fuses` tries to run `codesign` and fails. Disable and use autoSignDarwinBinariesHook instead
-  postPatch = ''
-    substituteInPlace ./build/fuses.mjs \
-      --replace-fail "resetAdHocDarwinSignature:" "// resetAdHocDarwinSignature:"
-  '';
-
-  offlineCache = fetchNpmDeps {
+  version = "32.8.0";
+
+  src =
+    if stdenv.hostPlatform.isLinux then
+      fetchFromGitHub {
+        owner = "jgraph";
+        repo = "drawio-desktop";
+        rev = "v${finalAttrs.version}";
+        fetchSubmodules = true;
+        hash = dist.hashSrc;
+      }
+    else
+      fetchzip {
+        url = "https://github.com/jgraph/drawio-desktop/releases/download/v${finalAttrs.version}/draw.io-arm64-${finalAttrs.version}.dmg";
+        inherit (dist) hash;
+        stripRoot = false;
+      };
+
+  offlineCache = lib.optionalString (!stdenv.hostPlatform.isDarwin) (fetchNpmDeps {
     src = finalAttrs.src;
-    hash = "sha256-N+htyaQHULcrZmSleIsmDB0GPxgod7OEhtHhl9PhSOQ=";
-  };
+    hash = dist.hashCache;
+  });
 
-  nativeBuildInputs = [
+  nativeBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     npm-lockfile-fix
     makeWrapper
     nodejs
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     copyDesktopItems
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.autoSignDarwinBinariesHook
   ];
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = true;
 
-  configurePhase = ''
+  configurePhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     runHook preConfigure
 
     export HOME="$TMPDIR"
@@ -62,21 +72,18 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postConfigure
   '';
 
-  buildPhase = ''
+  buildPhase = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
     runHook preBuild
 
     electron_dist="$(mktemp -d)"
     cp -r ${electron_44.dist}/. "$electron_dist"
     chmod -R u+w "$electron_dist"
 
-    sed -i "/afterSign/d" electron-builder-linux-mac.json
-
     npm exec electron-builder -- \
       --dir \
       --config electron-builder-linux-mac.json \
       -c.electronDist="$electron_dist" \
-      -c.electronVersion=${electron_44.version} \
-      -c.mac.identity=null
+      -c.electronVersion=${electron_44.version}
 
     runHook postBuild
   '';
@@ -87,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir -p $out/{Applications,bin}
-    mv dist/mac*/draw.io.app $out/Applications
+    mv ./draw.io.app $out/Applications
 
     # Symlinking `draw.io` doesn't work; seems to look for files in the wrong place.
     makeWrapper $out/Applications/draw.io.app/Contents/MacOS/draw.io $out/bin/drawio
