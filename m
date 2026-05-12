From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildLakePackage: make FOD use extendMkDerivation as well
Date: Tue, 12 May 2026 16:21:05 +0000
Message-ID: <519478.patch.cada9af7d2c6@nixpkgs.nixlore.dev>
In-Reply-To: <519478@nixpkgs.nixlore.dev>
References: <519478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519478/commits/cada9af7d2c62e7922742bac8e0361b2abec5113
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also add the usual suspects (strict, structuredAttrs)
---
 pkgs/build-support/lake/fetch-lake-deps.nix | 157 ++++++++++----------
 1 file changed, 81 insertions(+), 76 deletions(-)

diff --git a/pkgs/build-support/lake/fetch-lake-deps.nix b/pkgs/build-support/lake/fetch-lake-deps.nix
index acd165b8d7cd..af55dff26b8f 100644
--- a/pkgs/build-support/lake/fetch-lake-deps.nix
+++ b/pkgs/build-support/lake/fetch-lake-deps.nix
@@ -13,83 +13,88 @@
   jq,
 }:
 
-{
-  name,
-  src,
-  hash,
-  sourceRoot ? "",
-  patches ? [ ],
-  prePatch ? "",
-  postPatch ? "",
-  # Package names to skip (e.g. already packaged in nix).
-  excludePackages ? [ ],
-}:
-
-stdenvNoCC.mkDerivation {
-  name = "${name}-lake-deps";
-
-  inherit
-    src
-    sourceRoot
-    patches
-    prePatch
-    postPatch
-    ;
-
-  nativeBuildInputs = [
-    gitMinimal
-    cacert
-    jq
-  ];
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
 
-  impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
-    "GIT_PROXY_COMMAND"
-    "SOCKS_SERVER"
+  excludeDrvArgNames = [
+    "excludePackages"
   ];
 
-  dontConfigure = true;
-
-  buildPhase = ''
-    runHook preBuild
-
-    if [ ! -f lake-manifest.json ]; then
-      echo "fetchLakeDeps: lake-manifest.json not found" >&2
-      exit 1
-    fi
-
-    export HOME="$TMPDIR"
-    export GIT_SSL_CAINFO="$NIX_SSL_CERT_FILE"
-
-    mkdir -p "$TMPDIR/packages"
-
-    jq -c --argjson exclude ${lib.escapeShellArg (builtins.toJSON excludePackages)} \
-      '.packages[] | select(.type == "git") | select(.name as $n | $exclude | index($n) | not)' \
-      lake-manifest.json | while IFS= read -r pkg; do
-      name=$(echo "$pkg" | jq -r '.name')
-      url=$(echo "$pkg" | jq -r '.url')
-      rev=$(echo "$pkg" | jq -r '.rev')
-
-      echo "fetchLakeDeps: cloning $name ($url @ $rev)"
-
-      git clone --filter=blob:none --no-checkout "$url" "$TMPDIR/packages/$name"
-      git -C "$TMPDIR/packages/$name" checkout "$rev" --quiet
-
-      # Remove .git to make output deterministic
-      rm -rf "$TMPDIR/packages/$name/.git"
-    done
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mv "$TMPDIR/packages" "$out"
-    runHook postInstall
-  '';
-
-  dontFixup = true;
-
-  outputHashMode = "recursive";
-  outputHash = hash;
-  outputHashAlgo = if hash == "" then "sha256" else null;
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      src,
+      hash,
+      sourceRoot ? "",
+      patches ? [ ],
+      prePatch ? "",
+      postPatch ? "",
+      # Package names to skip (e.g. already packaged in nix).
+      excludePackages ? [ ],
+    }:
+    {
+      strictDeps = true;
+      __structuredAttrs = true;
+
+      pname = "${pname}-lake-deps";
+
+      nativeBuildInputs = [
+        gitMinimal
+        cacert
+        jq
+      ];
+
+      impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+        "GIT_PROXY_COMMAND"
+        "SOCKS_SERVER"
+      ];
+
+      dontConfigure = true;
+
+      buildPhase = ''
+        runHook preBuild
+
+        if [ ! -f lake-manifest.json ]; then
+          echo "fetchLakeDeps: lake-manifest.json not found" >&2
+          exit 1
+        fi
+
+        export HOME="$TMPDIR"
+        export GIT_SSL_CAINFO="$NIX_SSL_CERT_FILE"
+
+        mkdir -p "$TMPDIR/packages"
+
+        jq -c --argjson exclude ${lib.escapeShellArg (builtins.toJSON excludePackages)} \
+          '.packages[] | select(.type == "git") | select(.name as $n | $exclude | index($n) | not)' \
+          lake-manifest.json | while IFS= read -r pkg; do
+          name=$(echo "$pkg" | jq -r '.name')
+          url=$(echo "$pkg" | jq -r '.url')
+          rev=$(echo "$pkg" | jq -r '.rev')
+
+          echo "fetchLakeDeps: cloning $name ($url @ $rev)"
+
+          git clone --filter=blob:none --no-checkout "$url" "$TMPDIR/packages/$name"
+          git -C "$TMPDIR/packages/$name" checkout "$rev" --quiet
+
+          # Remove .git to make output deterministic
+          rm -rf "$TMPDIR/packages/$name/.git"
+        done
+
+        runHook postBuild
+      '';
+
+      installPhase = ''
+        runHook preInstall
+        mv "$TMPDIR/packages" "$out"
+        runHook postInstall
+      '';
+
+      dontFixup = true;
+
+      outputHashMode = "recursive";
+      outputHash = hash;
+      outputHashAlgo = if hash == "" then "sha256" else null;
+    };
 }
