From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kilocode-cli: 0.18.0 -> 0.25.1
Date: Fri, 16 Jan 2026 10:23:48 +0000
Message-ID: <480657.patch.7f9f9be2c0d3@nixpkgs.nixlore.dev>
In-Reply-To: <480657@nixpkgs.nixlore.dev>
References: <480657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480657/commits/7f9f9be2c0d34ddaf46f776bb6c022178d95839c
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilocode-cli/package.nix | 59 ++++++++++++++++++++----
 1 file changed, 49 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ki/kilocode-cli/package.nix b/pkgs/by-name/ki/kilocode-cli/package.nix
index 2d600ce64577..01531410a5ff 100644
--- a/pkgs/by-name/ki/kilocode-cli/package.nix
+++ b/pkgs/by-name/ki/kilocode-cli/package.nix
@@ -1,33 +1,46 @@
 {
   lib,
+  stdenv,
   stdenvNoCC,
   fetchFromGitHub,
   fetchPnpmDeps,
+  fetchNpmDeps,
   nodejs,
   writableTmpDirAsHomeHook,
   pnpmConfigHook,
   pnpm,
   unzip,
   patchelf,
+  autoPatchelfHook,
   ripgrep,
   versionCheckHook,
   nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kilocode-cli";
-  version = "0.18.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "Kilo-Org";
     repo = "kilocode";
     tag = "cli-v${finalAttrs.version}";
-    hash = "sha256-zEhv/tcKMR9D+aTVxaw3LBjbEBpuy4o0cpV/vowOFSY=";
+    hash = "sha256-XlJ9/9FABLpKVJXdIRzbzOpJVXdIzgFvPPeER1LRsuk=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 2;
-    hash = "sha256-fTCuTAEYNyqitBvOafQyi3BDqI/O7u7yEhSPH7FVDUg=";
+    fetcherVersion = 3;
+    hash = "sha256-Q/LamZwVaIQVILtXRi1RQrYtpxYJWEKPAt3knwm47S0=";
+  };
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-npm-deps";
+    inherit (finalAttrs) src;
+    sourceRoot = "${finalAttrs.src.name}/cli";
+    postPatch = ''
+      cp ./npm-shrinkwrap.dist.json ./npm-shrinkwrap.json
+    '';
+    hash = "sha256-wH4Gyd5nv8sCSQStFqIidoICvlXXEs2xNNX+DH133wA=";
   };
 
   buildInputs = [
@@ -41,7 +54,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     nodejs
     unzip
     patchelf
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isElf [ autoPatchelfHook ];
 
   strictDeps = true;
 
@@ -50,6 +64,36 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    mkdir -p ./cli/.dist/
+    find ./cli -maxdepth 1 -type f -name "*.dist.*" -print0 | while IFS= read -r -d "" file; do
+      cp "$file" "./cli/.dist/$(basename "$file" | sed 's/\.dist\././')"
+    done
+
+    if ! diff "$PWD/cli/npm-shrinkwrap.dist.json" "$npmDeps/package-lock.json"; then
+      echo "npm-shrinkwrap.json is out of date"
+      echo "The npm-shrinkwrap.json in src is not the same as the in $npmDeps."
+      echo "To fix the issue:"
+      echo '1. Use `lib.fakeHash` as the npmDepsHash value'
+      echo "2. Build the derivation and wait for it to fail with a hash mismatch"
+      echo "3. Copy the 'got: sha256-' value back into the npmDepsHash field"
+      exit 1
+    fi
+    export npm_config_cache="$npmDeps"
+    export npm_config_offline="true"
+    export npm_config_progress="false"
+    (
+      cd ./cli/.dist
+      npm ci --omit=dev --ignore-scripts
+      patchShebangs node_modules
+      if [ -d node_modules/@vscode/ripgrep ]; then
+        mkdir -p node_modules/@vscode/ripgrep/bin
+        ln -s ${lib.getExe ripgrep} node_modules/@vscode/ripgrep/bin/rg
+      fi
+      npm rebuild
+    )
+    substituteInPlace cli/package.json \
+      --replace-fail 'npm install --omit=dev --prefix ./dist' 'mv ./.dist/node_modules ./dist/node_modules'
+
     node --run cli:bundle
     touch ./cli/dist/.env
 
@@ -64,11 +108,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ln -s $out/lib/node_modules/@kilocode/cli/index.js $out/bin/kilocode
     chmod +x $out/bin/kilocode
 
-    pushd $out/lib/node_modules/@kilocode/cli
-    rm node_modules/@vscode/ripgrep/bin/rg
-    ln -s ${ripgrep}/bin/rg node_modules/@vscode/ripgrep/bin/rg
-    popd
-
     runHook postInstall
   '';
 
