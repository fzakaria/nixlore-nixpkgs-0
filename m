From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-veritas: init at 0.8.1
Date: Thu, 22 Oct 2026 13:45:52 +0000
Message-ID: <577378.patch.c3369220c98d@nixpkgs.nixlore.dev>
In-Reply-To: <577378@nixpkgs.nixlore.dev>
References: <577378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577378/commits/c3369220c98d248ad9e6e33a7be9297bb0ef8a3c
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing framework for GNU Guile.
---
 pkgs/by-name/gu/guile-veritas/package.nix | 70 +++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-veritas/package.nix

diff --git a/pkgs/by-name/gu/guile-veritas/package.nix b/pkgs/by-name/gu/guile-veritas/package.nix
new file mode 100644
index 000000000000..5bc182bdc546
--- /dev/null
+++ b/pkgs/by-name/gu/guile-veritas/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  guile-fibers,
+  guile-json,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-veritas";
+  version = "0.8.1";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "veritas";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Wt3HkssqoE/DBxuGYx4uazhKU1Xfv2BIrT7sfqMXHII=";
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
+  propagatedBuildInputs = [
+    guile-fibers
+    guile-json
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
+    "veritas veritas"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/veritas";
+    description = "Testing framework for GNU Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
