From: "Josep Bigorra" <jjbigorra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lenkesamler: init at 0.0.2
Date: Thu, 22 Oct 2026 13:46:05 +0000
Message-ID: <577382.patch.ad765a7ea5b4@nixpkgs.nixlore.dev>
In-Reply-To: <577382@nixpkgs.nixlore.dev>
References: <577382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577382/commits/ad765a7ea5b4039ae0e32f3e9777ffdbefc24ccb
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bookmark manager, sync tool and digital archive.
---
 pkgs/by-name/le/lenkesamler/package.nix | 103 ++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/le/lenkesamler/package.nix

diff --git a/pkgs/by-name/le/lenkesamler/package.nix b/pkgs/by-name/le/lenkesamler/package.nix
new file mode 100644
index 000000000000..db0e08aecd6a
--- /dev/null
+++ b/pkgs/by-name/le/lenkesamler/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  guile,
+  makeWrapper,
+  bash,
+  coreutils,
+  util-linux,
+  guile-json,
+  guile-gnutls,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lenkesamler";
+  version = "0.0.2";
+
+  src = fetchFromCodeberg {
+    owner = "jjba23";
+    repo = "lenkesamler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-3jrH0xObNjiK7RyEA6dAjWdEIGGqD1NbyRjjyLIU0xY=";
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
+    guile-json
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
+    install -Dm755 scripts/lenkesamler $out/bin/lenkesamler
+    install -Dm644 scripts/log.bash $out/share/scripts/log.bash
+    install -Dm644 resources/help.txt $out/share/resources/help.txt
+        runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/lenkesamler \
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
+          guile-json
+          guile-gnutls
+        ]
+      }" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteDir}:${
+        lib.makeSearchPath "share/guile/site/3.0" [
+          guile-json
+          guile-gnutls
+        ]
+      }"
+  '';
+
+  guileImportsCheck = [
+    "lenkesamler main"
+  ];
+
+  meta = {
+    homepage = "https://codeberg.org/jjba23/lenkesamler";
+    description = "Bookmark manager, sync tool and digital archive";
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "lenkesamler";
+    maintainers = [ lib.maintainers.jjba23 ];
+    platforms = guile.meta.platforms;
+  };
+})
