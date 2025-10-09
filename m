From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g-golf: init at 0.8.2
Date: Thu, 09 Oct 2025 10:01:41 +0000
Message-ID: <450231.patch.8df125fa8a6b@nixpkgs.nixlore.dev>
In-Reply-To: <450231@nixpkgs.nixlore.dev>
References: <450231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450231/commits/8df125fa8a6b504a6d7272afd311b545db5cccd0
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/g-/g-golf/package.nix | 85 ++++++++++++++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100644 pkgs/by-name/g-/g-golf/package.nix

diff --git a/pkgs/by-name/g-/g-golf/package.nix b/pkgs/by-name/g-/g-golf/package.nix
new file mode 100644
index 000000000000..871aa69539ba
--- /dev/null
+++ b/pkgs/by-name/g-/g-golf/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  glib,
+  gobject-introspection,
+  gtk3,
+  guile,
+  guile-lib,
+  pkg-config,
+  texinfo,
+  xvfb-run,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "g-golf";
+  version = "0.8.2";
+
+  src = fetchurl {
+    url = "mirror://gnu/g-golf/g-golf-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-eXO+RcHFckjPouX1rIhrlv712X0hLTx3s+uRnsLNHQM=";
+  };
+
+  strictDeps = true;
+
+  propagatedNativeBuildInputs = [
+    gobject-introspection
+  ];
+  nativeBuildInputs = [
+    guile
+    pkg-config
+    texinfo # for makeinfo
+  ];
+  buildInputs = [
+    guile
+  ];
+  postConfigure = ''
+    substituteInPlace g-golf/init.scm \
+      --replace-fail '"libgirepository-1.0"' '"${gobject-introspection}/lib/libgirepository-1.0.so"' \
+      --replace-fail '"libglib-2.0"' '"${glib.out}/lib/libglib-2.0.so"' \
+      --replace-fail '"libgobject-2.0"' '"${glib.out}/lib/libgobject-2.0.so"'
+  '';
+  postPatch = ''
+    substituteInPlace configure \
+      --replace-fail 'SITEDIR=' 'SITEDIR="${placeholder "out"}/${guile.siteDir}" #' \
+      --replace-fail 'SITECCACHEDIR=' SITECCACHEDIR="${placeholder "out"}/${guile.siteCcacheDir}" #'
+  '';
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+  enableParallelBuilding = true;
+
+  doCheck = true;
+  nativeCheckInputs = [
+    xvfb-run
+  ];
+  checkInputs = [
+    gtk3
+    guile-lib
+  ];
+  preCheck = ''
+    # In build environment, there is no /dev/tty
+    substituteInPlace test-suite/tests/gobject.scm \
+      --replace-warn /dev/tty /dev/null
+  '';
+  checkFlags = [
+    "GUILE_EXTENSIONS_PATH=$GUILE_EXTENSIONS_PATH:${gtk3.out}/lib"
+  ];
+  checkPhase = ''
+    runHook preCheck
+    xvfb-run make check
+    runHook postCheck
+  '';
+
+  preFixup = ''
+    substituteInPlace ${placeholder "out"}/${guile.siteDir}/g-golf/init.scm \
+      --replace-fail '"libg-golf"' '"${placeholder "out"}/lib/libg-golf.so"'
+  '';
+
+  meta = with lib; {
+    description = "GNOME object library for Guile";
+    homepage = "https://www.gnu.org/software/g-golf";
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ jboy ];
+    platforms = platforms.linux;
+  };
+})
