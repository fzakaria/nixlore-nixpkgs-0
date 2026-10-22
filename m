From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-kracht: init at 0.3.1
Date: Thu, 22 Oct 2026 13:45:48 +0000
Message-ID: <577377.patch.ea5abdf5888f@nixpkgs.nixlore.dev>
In-Reply-To: <577377@nixpkgs.nixlore.dev>
References: <577377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577377/commits/ea5abdf5888fc079c267d2111641ddb5fe116d10
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Utility library for GNU Guile.
---
 pkgs/by-name/gu/guile-kracht/package.nix | 63 ++++++++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-kracht/package.nix

diff --git a/pkgs/by-name/gu/guile-kracht/package.nix b/pkgs/by-name/gu/guile-kracht/package.nix
new file mode 100644
index 000000000000..95eb79f94eb3
--- /dev/null
+++ b/pkgs/by-name/gu/guile-kracht/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-kracht";
+  version = "0.3.1";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "kracht";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DjksuqjdY44vdS1QGTS5BbbU+FE21tR/OCkVbWAZy30=";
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
+    "kracht strings"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/kracht";
+    description = "Utility library for GNU Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
