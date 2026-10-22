From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-olive-css: init at 0.6.4
Date: Thu, 22 Oct 2026 13:45:55 +0000
Message-ID: <577379.patch.ff73f3d4d851@nixpkgs.nixlore.dev>
In-Reply-To: <577379@nixpkgs.nixlore.dev>
References: <577379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577379/commits/ff73f3d4d8516effb6554cb4544c7e9606831c48
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Utility-first CSS framework built with GNU Guile.
---
 pkgs/by-name/gu/guile-olive-css/package.nix | 63 +++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-olive-css/package.nix

diff --git a/pkgs/by-name/gu/guile-olive-css/package.nix b/pkgs/by-name/gu/guile-olive-css/package.nix
new file mode 100644
index 000000000000..899578b13fb8
--- /dev/null
+++ b/pkgs/by-name/gu/guile-olive-css/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-olive-css";
+  version = "0.6.4";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "olive-css";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-vq1Pd6ZMBBXiTxWjermy+jqZHZ+JucgcjinuPzqG7Kg=";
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
+    "olive-css main"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/olive-css";
+    description = "Utility-first CSS framework built with GNU Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
