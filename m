From: "yadokani389" <yadokani389@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] textlint-plugin-typst: init at 1.4.0
Date: Tue, 23 Dec 2025 00:20:38 +0000
Message-ID: <473451.patch.b442674ed5a9@nixpkgs.nixlore.dev>
In-Reply-To: <473451@nixpkgs.nixlore.dev>
References: <473451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473451/commits/b442674ed5a931d55e828403a4e3551169e5b4e8
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/textlint-plugin-typst/package.nix      | 118 ++++++++++++++++++
 .../by-name/te/textlint-plugin-typst/test.typ |   2 +
 2 files changed, 120 insertions(+)
 create mode 100644 pkgs/by-name/te/textlint-plugin-typst/package.nix
 create mode 100644 pkgs/by-name/te/textlint-plugin-typst/test.typ

diff --git a/pkgs/by-name/te/textlint-plugin-typst/package.nix b/pkgs/by-name/te/textlint-plugin-typst/package.nix
new file mode 100644
index 000000000000..9e37b0f75b2f
--- /dev/null
+++ b/pkgs/by-name/te/textlint-plugin-typst/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  bun,
+  symlinks,
+  nodejs-slim,
+  textlint,
+  textlint-plugin-typst,
+  textlint-rule-max-comma,
+}:
+
+let
+  pname = "textlint-plugin-typst";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "textlint";
+    repo = "textlint-plugin-typst";
+    rev = "v${version}";
+    hash = "sha256-ILS/uv+/0aePOduDBm04P/G6Y/PiouUl4zv9RI7OsdY=";
+  };
+
+  bunDeps = stdenvNoCC.mkDerivation {
+    pname = "${pname}-bun-deps";
+    inherit version src;
+
+    nativeBuildInputs = [
+      bun
+      symlinks
+    ];
+
+    dontConfigure = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+
+      bun install --force --frozen-lockfile --ignore-scripts --no-progress
+
+      # Converting an absolute path symbolic link to a relative path
+      symlinks -cr $BUN_INSTALL_CACHE_DIR
+
+      mkdir -p $out
+      cp -r $BUN_INSTALL_CACHE_DIR/* $out/
+
+      runHook postInstall
+    '';
+
+    # Required else we get errors that our fixed-output derivation references store paths
+    dontFixup = true;
+
+    outputHash = "sha256-L7Seb00ZDuVGlAIRvLFQ6s85vrFwvYXyAq+ZvKD3Vb0=";
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+  };
+
+in
+stdenvNoCC.mkDerivation {
+  inherit pname version src;
+
+  nativeBuildInputs = [
+    bun
+  ];
+
+  configurePhase = ''
+    runHook preConfigure
+
+    # BUN_INSTALL_CACHE_DIR must be writable
+    export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
+    cp -r ${bunDeps}/* $BUN_INSTALL_CACHE_DIR
+
+    bun install --frozen-lockfile --ignore-scripts --no-progress
+
+    runHook postConfigure
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    bun run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    local pkgdir="$out/lib/node_modules/${pname}"
+    mkdir -p $pkgdir
+
+    cp -r lib $pkgdir
+    cp package.json $pkgdir
+
+    rm -r node_modules
+    bun install --frozen-lockfile --ignore-scripts --no-progress --prod
+    cp -r node_modules $pkgdir
+
+    runHook postInstall
+  '';
+
+  passthru.tests = textlint.testPackages {
+    inherit (textlint-plugin-typst) pname;
+    rule = textlint-rule-max-comma;
+    plugin = textlint-plugin-typst;
+    testFile = ./test.typ;
+  };
+
+  meta = {
+    description = "Textlint plugin to lint Typst";
+    homepage = "https://github.com/textlint/textlint-plugin-typst";
+    changelog = "https://github.com/textlint/textlint-plugin-typst/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ yadokani389 ];
+    platforms = nodejs-slim.meta.platforms;
+  };
+}
diff --git a/pkgs/by-name/te/textlint-plugin-typst/test.typ b/pkgs/by-name/te/textlint-plugin-typst/test.typ
new file mode 100644
index 000000000000..55667341609a
--- /dev/null
+++ b/pkgs/by-name/te/textlint-plugin-typst/test.typ
@@ -0,0 +1,2 @@
+= textlint-plugin-typst test
+Nix, is a tool, that takes a unique approach to package management and system configuration, Learn how to make reproducible, declarative, and reliable systems.
