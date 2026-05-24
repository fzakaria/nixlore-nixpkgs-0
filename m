From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kulala-core: init at 0.6.0
Date: Sun, 24 May 2026 19:18:53 +0000
Message-ID: <523733.patch.53b94eaffc1d@nixpkgs.nixlore.dev>
In-Reply-To: <523733@nixpkgs.nixlore.dev>
References: <523733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523733/commits/53b94eaffc1d28ffca6c83acea19fcffbf833ef3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kulala-core/package.nix | 123 ++++++++++++++++++++++++
 1 file changed, 123 insertions(+)
 create mode 100644 pkgs/by-name/ku/kulala-core/package.nix

diff --git a/pkgs/by-name/ku/kulala-core/package.nix b/pkgs/by-name/ku/kulala-core/package.nix
new file mode 100644
index 000000000000..87c47608983c
--- /dev/null
+++ b/pkgs/by-name/ku/kulala-core/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  stdenv,
+  bun,
+  curl,
+  fetchFromGitHub,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "kulala-core";
+  version = "0.6.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mistweaverco";
+    repo = "kulala-core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qEPJFd1/C9F8oyUTx3PMmRS9B8kdjQT9O0bfoalAJ/k=";
+  };
+
+  node_modules = stdenv.mkDerivation {
+    pname = "${finalAttrs.pname}-node_modules";
+    inherit (finalAttrs) version src;
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    nativeBuildInputs = [
+      bun
+      writableTmpDirAsHomeHook
+    ];
+
+    dontConfigure = true;
+
+    buildPhase = ''
+      runHook preBuild
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+      bun install \
+        --cpu="*" \
+        --frozen-lockfile \
+        --ignore-scripts \
+        --no-progress \
+        --os="*"
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -R node_modules $out/
+
+      runHook postInstall
+    '';
+
+    dontFixup = true;
+
+    outputHash = "sha256-NjHm6KU6Cd0ZyL1c+bmNbEHb5E83/xjQ5UGRjY1hzgQ=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+  nativeBuildInputs = [
+    bun
+    makeWrapper
+  ];
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    cp -R ${finalAttrs.node_modules}/node_modules .
+    echo '{ "version": "${finalAttrs.version}" }' > packages/core/version.json
+    bun build src/cli.ts \
+      --define __KULALA_EMBED_CURL__=false \
+      --target bun \
+      --outfile dist/kulala-core.js \
+      --cwd packages/core
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 packages/core/dist/kulala-core.js $out/lib/kulala-core/kulala-core.js
+    makeWrapper ${lib.getExe bun} $out/bin/kulala-core \
+      --add-flags $out/lib/kulala-core/kulala-core.js \
+      --set KULALA_CURL_PATH ${lib.getExe curl}
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    kulalaResponse=$(
+      printf '%s' '{"action":"from_curl","curl":"curl https://example.com"}' | \
+        $out/bin/kulala-core
+    )
+    [[ "$kulalaResponse" = *'"ok": true'* ]]
+    [[ "$kulalaResponse" = *'GET https://example.com'* ]]
+
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Core parser and runner for kulala.nvim";
+    homepage = "https://github.com/mistweaverco/kulala-core";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+    mainProgram = "kulala-core";
+    platforms = bun.meta.platforms;
+  };
+})
