From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] araneola: init at 0.0.1
Date: Thu, 22 Oct 2026 13:46:12 +0000
Message-ID: <577384.patch.70ac5c86593f@nixpkgs.nixlore.dev>
In-Reply-To: <577384@nixpkgs.nixlore.dev>
References: <577384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577384/commits/70ac5c86593f93ac9534a2ad5c1764322048c7b0
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Web crawler and sitemap generator written in GNU Guile.
---
 pkgs/by-name/ar/araneola/package.nix | 107 +++++++++++++++++++++++++++
 1 file changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/ar/araneola/package.nix

diff --git a/pkgs/by-name/ar/araneola/package.nix b/pkgs/by-name/ar/araneola/package.nix
new file mode 100644
index 000000000000..646b3c01a5a8
--- /dev/null
+++ b/pkgs/by-name/ar/araneola/package.nix
@@ -0,0 +1,107 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  makeWrapper,
+  bash,
+  coreutils,
+  util-linux,
+  guile-scriba,
+  guile-lib,
+  guile-gnutls,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "araneola";
+  version = "0.0.1";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "araneola";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3fbojp3HL8tlVXtxDEdtUnJahj/n1MNXcCFEBDttaXA=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    guile
+    makeWrapper
+  ];
+  buildInputs = [
+    guile
+  ];
+
+  propagatedBuildInputs = [
+    guile-scriba
+    guile-lib
+    guile-gnutls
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
+        runHook preInstall
+    install -Dm755 scripts/araneola $out/bin/araneola
+    install -Dm644 scripts/log.bash $out/share/scripts/log.bash
+    install -Dm644 resources/help.txt $out/share/resources/help.txt
+        runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/araneola \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          coreutils
+          util-linux
+          guile
+        ]
+      } \
+      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:${
+        lib.makeSearchPath "share/guile/site/3.0" [
+          guile-scriba
+          guile-lib
+          guile-gnutls
+        ]
+      }" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteDir}:${
+        lib.makeSearchPath "share/guile/site/3.0" [
+          guile-scriba
+          guile-lib
+          guile-gnutls
+        ]
+      }"
+  '';
+
+  guileImportsCheck = [
+    "araneola main"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/araneola";
+    description = "Web crawler and sitemap generator written in GNU Guile";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "araneola";
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
