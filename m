From: "Rachala Raj" <rachaalaraj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bibata-caelestia: init at 0-unstable-2026-09-05
Date: Sat, 19 Sep 2026 07:52:02 +0000
Message-ID: <564814.patch.2370c1b281ae@nixpkgs.nixlore.dev>
In-Reply-To: <564814@nixpkgs.nixlore.dev>
References: <564814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564814/commits/2370c1b281ae1ee9b4eb2ff77e8dff74b54efe3c
X-GitHub-Login: rachalaraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (Gemini 3.8 Flash)
---
 pkgs/by-name/bi/bibata-caelestia/package.nix | 94 ++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/bi/bibata-caelestia/package.nix

diff --git a/pkgs/by-name/bi/bibata-caelestia/package.nix b/pkgs/by-name/bi/bibata-caelestia/package.nix
new file mode 100644
index 000000000000..e1597ec6cf26
--- /dev/null
+++ b/pkgs/by-name/bi/bibata-caelestia/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  python3,
+  gobject-introspection,
+  librsvg,
+  hyprcursor,
+  nix-update-script,
+}:
+
+let
+  pythonEnv = python3.withPackages (ps: [
+    ps.pygobject3
+    ps.pycairo
+    ps.pillow
+  ]);
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bibata-caelestia";
+  version = "0-unstable-2026-09-05";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "dim-ghub";
+    repo = "Bibata-Caelestia";
+    rev = "8b808e86b617ecc94ae500b1c32b804cc11dd57f";
+    hash = "sha256-Mjiwo1M28ghRmLDQzJc83irc9RDI/lYIh9A81V8M8qI=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    gobject-introspection
+    hyprcursor
+    pythonEnv
+  ];
+
+  buildInputs = [
+    librsvg
+  ];
+
+  postPatch = ''
+    substituteInPlace builder.py \
+      --replace-fail 'search_dirs.append(Path(__file__).parent / "templates")' \
+                     'search_dirs.append(Path(__file__).parent / "templates"); search_dirs.append(Path(os.environ.get("BIBATA_TEMPLATES_DIR", Path(__file__).resolve().parent.parent / "share/bibata-caelestia/templates")))'
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export HOME="$TMPDIR"
+    python3 builder.py build --dest "$TMPDIR/Bibata-Caelestia" --size 24
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -dm 0755 "$out/share/icons"
+    cp -rf "$TMPDIR/Bibata-Caelestia" "$out/share/icons/"
+
+    install -dm 0755 "$out/share/bibata-caelestia/templates"
+    cp -rf templates/*.svg "$out/share/bibata-caelestia/templates/"
+
+    install -Dm 0755 builder.py "$out/bin/bibata-caelestia-builder"
+    wrapProgram "$out/bin/bibata-caelestia-builder" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          hyprcursor
+          pythonEnv
+        ]
+      }" \
+      --prefix GI_TYPELIB_PATH : "${lib.makeSearchPath "lib/girepository-1.0" [ librsvg ]}" \
+      --set BIBATA_TEMPLATES_DIR "$out/share/bibata-caelestia/templates"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Dynamic Material You themeable cursor theme based on Bibata Modern Classic for Caelestia";
+    homepage = "https://github.com/dim-ghub/Bibata-Caelestia";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ rachalaraj ];
+    mainProgram = "bibata-caelestia-builder";
+    platforms = lib.platforms.linux;
+  };
+})
