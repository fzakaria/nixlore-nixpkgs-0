From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mma: rename from MMA
Date: Sun, 08 Feb 2026 21:03:42 +0000
Message-ID: <488474.patch.80015d92945f@nixpkgs.nixlore.dev>
In-Reply-To: <488474@nixpkgs.nixlore.dev>
References: <488474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488474/commits/80015d92945f235d30d000457ca7341897404b77
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 pkgs/by-name/mm/MMA/package.nix | 81 ---------------------------------
 pkgs/by-name/mm/mma/package.nix | 81 +++++++++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix      |  1 +
 3 files changed, 82 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/by-name/mm/MMA/package.nix
 create mode 100644 pkgs/by-name/mm/mma/package.nix

diff --git a/pkgs/by-name/mm/MMA/package.nix b/pkgs/by-name/mm/MMA/package.nix
deleted file mode 100644
index 65f131ff8623..000000000000
--- a/pkgs/by-name/mm/MMA/package.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  python3,
-  alsa-utils,
-  timidity,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "25.05.0";
-  pname = "mma";
-
-  src = fetchurl {
-    url = "https://www.mellowood.ca/mma/mma-bin-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-J72uTwAlWa/dRPf7/lO1epbmjTQar+3/U//+IJ9u4PM=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    python3
-    alsa-utils
-    timidity
-  ];
-
-  patchPhase = ''
-    sed -i 's@/usr/bin/aplaymidi@/${alsa-utils}/bin/aplaymidi@g' mma-splitrec
-    sed -i 's@/usr/bin/aplaymidi@/${alsa-utils}/bin/aplaymidi@g' util/mma-splitrec.py
-    sed -i 's@/usr/bin/arecord@/${alsa-utils}/bin/arecord@g' mma-splitrec
-    sed -i 's@/usr/bin/arecord@/${alsa-utils}/bin/arecord@g' util/mma-splitrec.py
-    sed -i 's@/usr/bin/timidity@/${timidity}/bin/timidity@g' mma-splitrec
-    sed -i 's@/usr/bin/timidity@/${timidity}/bin/timidity@g' util/mma-splitrec.py
-    find . -type f | xargs sed -i 's@/usr/bin/env python@${python3.interpreter}@g'
-    find . -type f | xargs sed -i 's@/usr/bin/python3@${python3.interpreter}@g'
-  '';
-
-  installPhase = ''
-    mkdir -p $out/{bin,share/mma,share/man/man1,share/man/man8}
-    mkdir -p $out/etc
-
-    cp mma.py $out/bin/mma
-    cp mma-gb $out/bin/mma-gb
-    cp mma-libdoc $out/bin/mma-libdoc
-    cp mma-renum $out/bin/mma-renum
-    cp mma-splitrec $out/bin/mma-splitrec
-    cp util/mma-mnx.py $out/bin/mma-mnx
-    cp util/mma-rm2std.py $out/bin/mma-rm2std
-    cp util/mmatabs.py $out/bin/mmatabs
-    cp util/mup2mma.py $out/bin/mup2mma
-    cp util/pg2mma.py $out/bin/pg2mma
-    cp util/synthsplit.py $out/bin/mma-synthsplit
-    cp -r {docs,egs,includes,lib,MMA,text,plugins} $out/share/mma
-
-    cp util/README.* $out/share/mma/docs
-    mv $out/share/mma/docs/man/mma-libdoc.8 $out/share/man/man8
-    mv $out/share/mma/docs/man/mma-renum.1 $out/share/man/man1
-    mv $out/share/mma/docs/man/mma.1 $out/share/man/man1
-    mv $out/share/mma/docs/man/mma-gb.1 $out/share/man/man1
-    rm -rf $out/share/mma/docs/man
-    find $out -type f | xargs sed -i "s@/usr/share/mma@$out/share/mma@g"
-  '';
-
-  preFixup = ''
-    PYTHONPATH=$out/share/mma/:$PYTHONPATH
-    for f in $out/bin/*; do
-          wrapProgram $f \
-           --prefix PYTHONPATH : $PYTHONPATH
-    done
-    cd $out/share/mma/
-    $out/bin/mma -G
-  '';
-
-  meta = {
-    description = "Creates MIDI tracks for a soloist to perform over from a user supplied file containing chords";
-    homepage = "https://www.mellowood.ca/mma/index.html";
-    license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.magnetophon ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/mm/mma/package.nix b/pkgs/by-name/mm/mma/package.nix
new file mode 100644
index 000000000000..65f131ff8623
--- /dev/null
+++ b/pkgs/by-name/mm/mma/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  python3,
+  alsa-utils,
+  timidity,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "25.05.0";
+  pname = "mma";
+
+  src = fetchurl {
+    url = "https://www.mellowood.ca/mma/mma-bin-${finalAttrs.version}.tar.gz";
+    sha256 = "sha256-J72uTwAlWa/dRPf7/lO1epbmjTQar+3/U//+IJ9u4PM=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [
+    python3
+    alsa-utils
+    timidity
+  ];
+
+  patchPhase = ''
+    sed -i 's@/usr/bin/aplaymidi@/${alsa-utils}/bin/aplaymidi@g' mma-splitrec
+    sed -i 's@/usr/bin/aplaymidi@/${alsa-utils}/bin/aplaymidi@g' util/mma-splitrec.py
+    sed -i 's@/usr/bin/arecord@/${alsa-utils}/bin/arecord@g' mma-splitrec
+    sed -i 's@/usr/bin/arecord@/${alsa-utils}/bin/arecord@g' util/mma-splitrec.py
+    sed -i 's@/usr/bin/timidity@/${timidity}/bin/timidity@g' mma-splitrec
+    sed -i 's@/usr/bin/timidity@/${timidity}/bin/timidity@g' util/mma-splitrec.py
+    find . -type f | xargs sed -i 's@/usr/bin/env python@${python3.interpreter}@g'
+    find . -type f | xargs sed -i 's@/usr/bin/python3@${python3.interpreter}@g'
+  '';
+
+  installPhase = ''
+    mkdir -p $out/{bin,share/mma,share/man/man1,share/man/man8}
+    mkdir -p $out/etc
+
+    cp mma.py $out/bin/mma
+    cp mma-gb $out/bin/mma-gb
+    cp mma-libdoc $out/bin/mma-libdoc
+    cp mma-renum $out/bin/mma-renum
+    cp mma-splitrec $out/bin/mma-splitrec
+    cp util/mma-mnx.py $out/bin/mma-mnx
+    cp util/mma-rm2std.py $out/bin/mma-rm2std
+    cp util/mmatabs.py $out/bin/mmatabs
+    cp util/mup2mma.py $out/bin/mup2mma
+    cp util/pg2mma.py $out/bin/pg2mma
+    cp util/synthsplit.py $out/bin/mma-synthsplit
+    cp -r {docs,egs,includes,lib,MMA,text,plugins} $out/share/mma
+
+    cp util/README.* $out/share/mma/docs
+    mv $out/share/mma/docs/man/mma-libdoc.8 $out/share/man/man8
+    mv $out/share/mma/docs/man/mma-renum.1 $out/share/man/man1
+    mv $out/share/mma/docs/man/mma.1 $out/share/man/man1
+    mv $out/share/mma/docs/man/mma-gb.1 $out/share/man/man1
+    rm -rf $out/share/mma/docs/man
+    find $out -type f | xargs sed -i "s@/usr/share/mma@$out/share/mma@g"
+  '';
+
+  preFixup = ''
+    PYTHONPATH=$out/share/mma/:$PYTHONPATH
+    for f in $out/bin/*; do
+          wrapProgram $f \
+           --prefix PYTHONPATH : $PYTHONPATH
+    done
+    cd $out/share/mma/
+    $out/bin/mma -G
+  '';
+
+  meta = {
+    description = "Creates MIDI tracks for a soloist to perform over from a user supplied file containing chords";
+    homepage = "https://www.mellowood.ca/mma/index.html";
+    license = lib.licenses.gpl2;
+    maintainers = [ lib.maintainers.magnetophon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 45239bd1f633..060300c99a61 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1260,6 +1260,7 @@ mapAliases {
   miru = throw "'miru' has been removed due to lack maintenance"; # Added 2025-08-21
   mlir_16 = throw "mlir_16 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
   mlir_17 = throw "mlir_17 has been removed, as it is unmaintained and obsolete"; # Added 2025-08-09
+  MMA = mma; # Added 2026-02-08
   mmsd = throw "'mmsd' has been removed due to being unmaintained upstream. Consider using 'mmsd-tng' instead"; # Added 2025-06-07
   mmutils = throw "'mmutils' has been removed due to being unmaintained upstream"; # Added 2025-08-29
   moar = warnAlias "`moar` has been renamed to `moor` by upstream in v2.0.0. See https://github.com/walles/moor/pull/305 for more." pkgs.moor; # Added 2025-09-02
