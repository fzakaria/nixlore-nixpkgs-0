From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-orgwebalchemy: init at 1.2.1
Date: Thu, 22 Oct 2026 13:45:58 +0000
Message-ID: <577380.patch.e80d282ae9f3@nixpkgs.nixlore.dev>
In-Reply-To: <577380@nixpkgs.nixlore.dev>
References: <577380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577380/commits/e80d282ae9f32f37e820f73ddd3fcb730611496a
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Org-mode to HTML and Markdown converter written in GNU Guile.
---
 .../gu/guile-orgwebalchemy/package.nix        | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-orgwebalchemy/package.nix

diff --git a/pkgs/by-name/gu/guile-orgwebalchemy/package.nix b/pkgs/by-name/gu/guile-orgwebalchemy/package.nix
new file mode 100644
index 000000000000..ae0535d8b82f
--- /dev/null
+++ b/pkgs/by-name/gu/guile-orgwebalchemy/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-orgwebalchemy";
+  version = "1.2.1";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "orgwebalchemy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1p/XF2N4b339uTRaMnuG+foIzquMD1y9sCYPoCmxlDE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    guile
+  ];
+  buildInputs = [
+    guile
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    siteDir=$out/${guile.siteDir}
+    install -d "$siteDir"
+    cp -R src/. "$siteDir"/
+
+    export GUILE_AUTO_COMPILE=0
+    export GUILE_LOAD_PATH="$siteDir''${GUILE_LOAD_PATH:+:$GUILE_LOAD_PATH}"
+
+    find src -name '*.scm' | while IFS= read -r file; do
+      rel="''${file#src/}"
+      guild compile -o "$siteDir/''${rel%.scm}.go" "$file"
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    runHook postInstall
+  '';
+
+  guileImportsCheck = [
+    "orgwebalchemy html"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/orgwebalchemy";
+    description = "Org-mode to HTML and Markdown converter written in GNU Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
