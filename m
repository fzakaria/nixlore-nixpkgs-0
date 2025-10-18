From: "Nemin" <bergengocia@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-colorized: init at 0-unstable-2019-12-05
Date: Sat, 18 Oct 2025 13:00:02 +0000
Message-ID: <453219.patch.ce9d8608fd22@nixpkgs.nixlore.dev>
In-Reply-To: <453219@nixpkgs.nixlore.dev>
References: <453219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453219/commits/ce9d8608fd22e701bb64f7384c6e663ac692aa22
X-GitHub-Login: Nemin32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-colorized/package.nix | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-colorized/package.nix

diff --git a/pkgs/by-name/gu/guile-colorized/package.nix b/pkgs/by-name/gu/guile-colorized/package.nix
new file mode 100644
index 000000000000..90a24df13f24
--- /dev/null
+++ b/pkgs/by-name/gu/guile-colorized/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchgit,
+  stdenv,
+  guile,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-colorized";
+  version = "0-unstable-2019-12-05";
+
+  src = fetchgit {
+    url = "https://gitlab.com/NalaGinrut/guile-colorized";
+    rev = "1625a79f0e31849ebd537e2a58793fb45678c58f";
+    hash = "sha256-MxRFt3dPOBA/u2RbdnwWCfS6qjnVYtiuV7K+B6SFp4w=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ guile ];
+  buildInputs = [ guile ];
+
+  preConfigure = ''
+    export GUILE_AUTO_COMPILE=0
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    site_dir="$out/share/guile/3.0"
+    lib_dir="$out/lib/guile/3.0/site-ccache"
+
+    export GUILE_LOAD_PATH=.:$site_dir:...:$GUILE_LOAD_PATH
+    export GUILE_LOAD_COMPILED_PATH=.:$lib_dir:...:$GUILE_LOAD_COMPILE
+
+    mkdir -p $site_dir/ice-9
+    cp $src/ice-9/colorized.scm $site_dir/ice-9
+    guild compile $site_dir/ice-9/colorized.scm -o $lib_dir/ice-9/colorized.go
+
+    runHook postBuild
+  '';
+
+  dontInstall = true;
+
+  meta = {
+    description = "Colorized REPL for GNU Guile";
+    homepage = "https://gitlab.com/NalaGinrut/guile-colorized/";
+    license = lib.licenses.gpl3Plus;
+    platforms = guile.meta.platforms;
+    maintainers = with lib.maintainers; [ nemin ];
+  };
+})
