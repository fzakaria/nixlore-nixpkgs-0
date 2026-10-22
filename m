From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iter-vitae: init at 1.0.1
Date: Thu, 22 Oct 2026 13:46:02 +0000
Message-ID: <577381.patch.9a85c7d0c00b@nixpkgs.nixlore.dev>
In-Reply-To: <577381@nixpkgs.nixlore.dev>
References: <577381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577381/commits/9a85c7d0c00bd9c2dc6776dac050c3da2207f963
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resume and curriculum vitae generator written in GNU Guile.
---
 pkgs/by-name/it/iter-vitae/package.nix | 86 ++++++++++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/it/iter-vitae/package.nix

diff --git a/pkgs/by-name/it/iter-vitae/package.nix b/pkgs/by-name/it/iter-vitae/package.nix
new file mode 100644
index 000000000000..415351947a9d
--- /dev/null
+++ b/pkgs/by-name/it/iter-vitae/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  makeWrapper,
+  bash,
+  coreutils,
+  util-linux,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iter-vitae";
+  version = "1.0.1";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "iter-vitae";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wQQXPmAC+naEhgljxJcXt9j6gojoMy/YMEzcK7HYBTQ=";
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
+    install -Dm755 scripts/iter-vitae $out/bin/iter-vitae
+    install -Dm644 resources/help.txt $out/share/resources/help.txt
+    install -Dm644 resources/css/*.css -t $out/share/resources/css/
+        runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/iter-vitae \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          bash
+          coreutils
+          util-linux
+          guile
+        ]
+      } \
+      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteDir}"
+  '';
+
+  guileImportsCheck = [
+    "iter-vitae main"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/iter-vitae";
+    description = "Resume and curriculum vitae generator written in GNU Guile";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "iter-vitae";
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
