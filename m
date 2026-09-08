From: "Morgan Arnold" <morgan.arnold@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gliver: init at 0.0.3
Date: Tue, 08 Sep 2026 03:12:56 +0000
Message-ID: <561133.patch.b0d34deeec47@nixpkgs.nixlore.dev>
In-Reply-To: <561133@nixpkgs.nixlore.dev>
References: <561133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561133/commits/b0d34deeec478ebb1a7b55eebe6e270fe5c587e5
X-GitHub-Login: CrashAndSideburns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260908031256.CBpza-yciUSPx1P2pGH5pXoMoaGuTyeH_ddTJU_-WIE@z>

---
 pkgs/by-name/gl/gliver/package.nix | 68 ++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/gl/gliver/package.nix

diff --git a/pkgs/by-name/gl/gliver/package.nix b/pkgs/by-name/gl/gliver/package.nix
new file mode 100644
index 000000000000..54f991292d0b
--- /dev/null
+++ b/pkgs/by-name/gl/gliver/package.nix
@@ -0,0 +1,68 @@
+{
+  fetchgit,
+  guile,
+  guile-cairo,
+  lib,
+  libxkbcommon,
+  makeBinaryWrapper,
+  pango,
+  pkg-config,
+  river,
+  stdenv,
+  wayland,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gliver";
+  version = "0.0.3";
+
+  src = fetchgit {
+    url = "https://codeberg.org/ebeem/gliver";
+    rev = "ad947d2de4cc854ea2cbd7b30624a59b6b52a176";
+    hash = "sha256-RlhJvM3hsFiy/SW4Pw30dKB/iMlqqVUZpSDFXxYZF4c=";
+  };
+
+  __structuredAttrs = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    guile
+    guile-cairo
+    libxkbcommon
+    makeBinaryWrapper
+    pango
+    pkg-config
+    river
+    wayland
+  ];
+
+  buildInputs = [
+    guile
+    guile-cairo
+    libxkbcommon
+    pango
+    river
+    wayland
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/gliver \
+      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH"
+    wrapProgram $out/bin/gliver-repl \
+      --prefix GUILE_LOAD_PATH : "$out/${guile.siteDir}:$GUILE_LOAD_PATH" \
+      --prefix GUILE_LOAD_COMPILED_PATH : "$out/${guile.siteCcacheDir}:$GUILE_LOAD_COMPILED_PATH"
+  '';
+
+  meta = {
+    description = "Guile-based window manager for Wayland";
+    mainProgram = "gliver";
+    homepage = "https://codeberg.org/ebeem/gliver";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ mra ];
+    inherit (river.meta) platforms;
+  };
+})
