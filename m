From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-hygguile: init at 2.7.3
Date: Thu, 22 Oct 2026 14:32:57 +0000
Message-ID: <577404.patch.a8e83fe85ce6@nixpkgs.nixlore.dev>
In-Reply-To: <577404@nixpkgs.nixlore.dev>
References: <577404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577404/commits/a8e83fe85ce6bd85348c509a66357ac71d7202cb
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Web UI component library for GNU Guile, built on SXML and Olive CSS.
---
 pkgs/by-name/gu/guile-hygguile/package.nix | 67 ++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-hygguile/package.nix

diff --git a/pkgs/by-name/gu/guile-hygguile/package.nix b/pkgs/by-name/gu/guile-hygguile/package.nix
new file mode 100644
index 000000000000..8a46e2f64a8d
--- /dev/null
+++ b/pkgs/by-name/gu/guile-hygguile/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  guile-uuid,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-hygguile";
+  version = "2.7.3";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "hygguile";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dmtBeT0E6/17W5cBax/sM3kd9fPgFxvbMLFTTvJqWWQ=";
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
+  propagatedBuildInputs = [
+    guile-uuid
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
+    "hygguile hygguile"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/hygguile";
+    description = "Web UI component library for GNU Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
