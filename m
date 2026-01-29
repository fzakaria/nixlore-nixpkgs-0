From: "Tobi Lehman" <tobi.lehman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qmd: init at 0-unstable-2026-01-28
Date: Thu, 29 Jan 2026 01:09:23 +0000
Message-ID: <484930.patch.915af9d45073@nixpkgs.nixlore.dev>
In-Reply-To: <484930@nixpkgs.nixlore.dev>
References: <484930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484930/commits/915af9d450739e334bb4b48371f36897e60327b2
X-GitHub-Login: tlehman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On-device search engine combining BM25, vector search, and LLM
reranking for markdown notes and knowledge bases.

https://github.com/tobi/qmd
---
 pkgs/by-name/qm/qmd/package.nix | 85 +++++++++++++++++++++++++++++++++
 pkgs/by-name/qm/qmd/pin.json    |  9 ++++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/qm/qmd/package.nix
 create mode 100644 pkgs/by-name/qm/qmd/pin.json

diff --git a/pkgs/by-name/qm/qmd/package.nix b/pkgs/by-name/qm/qmd/package.nix
new file mode 100644
index 000000000000..0fcd9ff1d925
--- /dev/null
+++ b/pkgs/by-name/qm/qmd/package.nix
@@ -0,0 +1,85 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  bun,
+  makeBinaryWrapper,
+  sqlite,
+  runCommand,
+}:
+let
+  pin = lib.importJSON ./pin.json;
+  src = fetchFromGitHub {
+    owner = "tobi";
+    repo = "qmd";
+    rev = pin.rev;
+    hash = pin.srcHash;
+  };
+  node_modules = stdenv.mkDerivation {
+    pname = "qmd-node_modules";
+    inherit src;
+    version = pin.version;
+    impureEnvVars = lib.fetchers.proxyImpureEnvVars ++ [
+      "GIT_PROXY_COMMAND"
+      "SOCKS_SERVER"
+    ];
+    nativeBuildInputs = [ bun ];
+    dontConfigure = true;
+    buildPhase = ''
+      export HOME=$(mktemp -d)
+      bun install --no-progress --frozen-lockfile
+    '';
+    installPhase = ''
+      mkdir -p $out/node_modules
+      cp -R ./node_modules $out
+    '';
+    dontPatchShebangs = true;
+    dontFixup = true;
+    outputHash = pin."${stdenv.system}";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qmd";
+  version = pin.version;
+  inherit src;
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  buildInputs = [ sqlite ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/qmd
+    mkdir -p $out/bin
+
+    ln -s ${node_modules}/node_modules $out/lib/qmd/node_modules
+    cp -r src $out/lib/qmd/
+    cp package.json $out/lib/qmd/
+
+    makeBinaryWrapper ${bun}/bin/bun $out/bin/qmd \
+      --add-flags "run --prefer-offline --no-install --cwd $out/lib/qmd $out/lib/qmd/src/qmd.ts" \
+      --set DYLD_LIBRARY_PATH "${sqlite.out}/lib" \
+      --set LD_LIBRARY_PATH "${sqlite.out}/lib"
+
+    runHook postInstall
+  '';
+
+  passthru.tests.version = runCommand "qmd-test" { } ''
+    ${lib.getExe finalAttrs.finalPackage} --help > $out
+    grep -q "qmd collection add" $out
+  '';
+
+  meta = {
+    description = "On-device search engine for markdown notes and knowledge bases";
+    homepage = "https://github.com/tobi/qmd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tlehman ];
+    mainProgram = "qmd";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/qm/qmd/pin.json b/pkgs/by-name/qm/qmd/pin.json
new file mode 100644
index 000000000000..7880ef67d003
--- /dev/null
+++ b/pkgs/by-name/qm/qmd/pin.json
@@ -0,0 +1,9 @@
+{
+  "version": "0-unstable-2026-01-28",
+  "rev": "64c6e6c2e30d6063e0020db0b5eb515c56f7f08e",
+  "srcHash": "sha256-0yWy0KhlMIbl3OM3nCMNR3XDtLppGVb7aNmjm+KA008=",
+  "x86_64-linux": "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=",
+  "x86_64-darwin": "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=",
+  "aarch64-darwin": "sha256-6k2hfzTqbqqfq/9dBCb+LdP7qRRjKKyUeq43SCeQJ14=",
+  "aarch64-linux": "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
+}
