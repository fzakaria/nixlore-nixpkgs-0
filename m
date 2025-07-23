From: "S0AndS0" <strangerthanbland@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dictdDBs.gcide: init at 0.54
Date: Wed, 23 Jul 2025 00:55:11 +0000
Message-ID: <427615.patch.5bcba685c2f5@nixpkgs.nixlore.dev>
In-Reply-To: <427615@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615/commits/5bcba685c2f518f3d4cef250d17364a6dc13659d
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This _should_ fix #248974 by yoinking, and translating, AUR's packaging
of [`dict-gcide`](https://aur.archlinux.org/packages/dict-gcide) into
something that conforms to NixOS expectations.

And may also address questions found on
[discourse](https://discourse.nixos.org/t/dict-offline-version/33004)

:warning: `sed-scripts` are a source of future fragility, and updates
here for NixOS will lag behind those provided by AUR team.

Big thanks to @respiranto for adding license info to sed scripts!

```bash
git clone https://aur.archlinux.org/dict-gcide.git &&
  git checkout ff81bcc526e3716f58a616a95d1f12b00ceb5695
```
---
 pkgs/servers/dict/dictd-db.nix                |   1 +
 pkgs/servers/dict/gcide/default.nix           | 102 ++++++++++++++++++
 pkgs/servers/dict/gcide/sed-scripts/check.sed |  33 ++++++
 pkgs/servers/dict/gcide/sed-scripts/fixes.sed |  17 +++
 .../dict/gcide/sed-scripts/post_webfilter.sed |  59 ++++++++++
 5 files changed, 212 insertions(+)
 create mode 100644 pkgs/servers/dict/gcide/default.nix
 create mode 100644 pkgs/servers/dict/gcide/sed-scripts/check.sed
 create mode 100644 pkgs/servers/dict/gcide/sed-scripts/fixes.sed
 create mode 100644 pkgs/servers/dict/gcide/sed-scripts/post_webfilter.sed

diff --git a/pkgs/servers/dict/dictd-db.nix b/pkgs/servers/dict/dictd-db.nix
index 3f6af00de4f5..83a0a02fd784 100644
--- a/pkgs/servers/dict/dictd-db.nix
+++ b/pkgs/servers/dict/dictd-db.nix
@@ -119,5 +119,6 @@ rec {
     locale = "en_UK";
   };
   wordnet = callPackage ./dictd-wordnet.nix { };
+  gcide = callPackage ./gcide { };
   wiktionary = callPackage ./wiktionary { };
 }
diff --git a/pkgs/servers/dict/gcide/default.nix b/pkgs/servers/dict/gcide/default.nix
new file mode 100644
index 000000000000..e10f56f11e27
--- /dev/null
+++ b/pkgs/servers/dict/gcide/default.nix
@@ -0,0 +1,102 @@
+{
+  autoreconfHook,
+  bison,
+  dict,
+  fetchurl,
+  flex,
+  lib,
+  libmaa,
+  stdenv,
+}:
+
+let
+  sed-scripts = {
+    check = ./sed-scripts/check.sed;
+    fixes = ./sed-scripts/fixes.sed;
+    post_webfilter = ./sed-scripts/post_webfilter.sed;
+  };
+
+  major_debver = "0.48";
+  debver = "${major_debver}.5+nmu4";
+in
+stdenv.mkDerivation rec {
+  pname = "dict-gcide";
+  version = "0.54";
+
+  dbName = pname;
+
+  sourceRoot = "./dict-gcide";
+  srcs = [
+    (fetchurl {
+      url = "https://deb.debian.org/debian/pool/main/d/dict-gcide/dict-gcide_${debver}.tar.xz";
+      hash = "sha256-45ITB4SnyRycjchdseFP5J+XhZfp6J2Dm5q+DJ/N4A4=";
+    })
+    (fetchurl {
+      url = "https://ftp.gnu.org/gnu/gcide/gcide-${version}.tar.xz";
+      hash = "sha256-IkFvbzYXWxYNw4i3VHUSUU1GRHPPfXyJjXOO+ybFHUI=";
+    })
+  ];
+
+  buildInputs = [
+    libmaa
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    dict
+    flex
+  ];
+
+  postPatch = ''
+    sed -Ei "/The Collaborative International Dictionary of English v.${major_debver}/ {
+      s/${major_debver}/${version}/ ;
+    }" scan.l;
+  '';
+
+  postBuild = ''
+    ## Do the conversion explicitly, instead of `make db', to account for all
+    ## the differences to the original build process.
+    ## LANG=C is required so that the index file is properly sorted.
+    sed -Ef "${sed-scripts.fixes}" ../gcide-${version}/CIDE.?  |
+      sed -f debian/sedfile |
+      ./webfilter |
+      sed -Ef "${sed-scripts.post_webfilter}" |
+      tee pre_webfmt.data |
+      LANG=C ./webfmt -c
+
+    ## `dictzip -v' neglects to print a final newline.
+    dictzip -v gcide.dict; echo
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    errors="$(sed -nEf "${sed-scripts.check}" < ./pre_webfmt.data)";
+
+    if test -n "$errors"; then
+      printf >&2 'Errors found:\n';
+      printf >&2 '%s\n' "$errors";
+      exit 1;
+    fi
+  '';
+
+  installPhase = ''
+    runHook preInstall;
+    install -Dm 0644 -t "$out/share/dictd/" ./gcide.{dict.dz,index};
+
+    echo "en_US.UTF-8" > "$out/share/dictd/locale";
+
+    install -Dm 0644 -t "$out/share/doc/dict-gcide/" ../gcide-${version}/{README,INFO,pronunc.txt};
+    runHook postInstall;
+  '';
+
+  meta = {
+    description = "GNU version of the Collaborative International Dictionary of English";
+    homepage = "https://gcide.gnu.org.ua/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      S0AndS0
+    ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/dict/gcide/sed-scripts/check.sed b/pkgs/servers/dict/gcide/sed-scripts/check.sed
new file mode 100644
index 000000000000..23c7e04bd76a
--- /dev/null
+++ b/pkgs/servers/dict/gcide/sed-scripts/check.sed
@@ -0,0 +1,33 @@
+#!/usr/bin/env -S sed -nEf
+
+# SPDX-FileCopyrightText: 2018 Einhard Leichtfuß <alguien@respiranto.de>
+# SPDX-License-Identifier: GPL-3.0-or-later
+
+# Small sed script to find (possible) problems.
+# Particularly to be used on update to a new gcide version.
+#
+# To be run before webfmt.
+# For each test, below the action formerly in post_webfmt.sed.
+#  - disregarding whether it is a good one or not.
+#
+# If this script prints anything, webfmt probably fails.
+#
+
+
+\`<col>([^<]*),? <cd>([^<]*)</col>` p
+#s`<col>([^<]*),? <cd>([^<]*)</col>`<col>\1</col>, <cd>\2`g
+
+\`<qau>([^<]*)(<break>)` p
+#s`<qau>([^<]*)(<break>)`<qau>\1</qau>\2`
+
+\`^([^<]*)</qau>` p
+#s`^([^<]*)</qau>`\1`
+
+\`^([^<]*)</au>` p
+#s`^([^<]*)</au>`\1`
+
+\`</>` p
+#s`</>``g
+
+
+# vi: ts=2 sw=0 et
diff --git a/pkgs/servers/dict/gcide/sed-scripts/fixes.sed b/pkgs/servers/dict/gcide/sed-scripts/fixes.sed
new file mode 100644
index 000000000000..8365cd8089ca
--- /dev/null
+++ b/pkgs/servers/dict/gcide/sed-scripts/fixes.sed
@@ -0,0 +1,17 @@
+#!/usr/bin/env -S sed -Ef
+
+# SPDX-FileCopyrightText: 2025 Einhard Leichtfuß <alguien@respiranto.de>
+# SPDX-License-Identifier: GPL-3.0-or-later
+
+# Miscellaneous fixes.
+#
+# To be applied directly to the `CIDE.?` files.
+#
+
+
+## CIDE.B
+
+s`Sate (of Kentucky)`State \1`g
+
+
+# vi: ts=2 sw=0 et
diff --git a/pkgs/servers/dict/gcide/sed-scripts/post_webfilter.sed b/pkgs/servers/dict/gcide/sed-scripts/post_webfilter.sed
new file mode 100644
index 000000000000..1eb079f92792
--- /dev/null
+++ b/pkgs/servers/dict/gcide/sed-scripts/post_webfilter.sed
@@ -0,0 +1,59 @@
+#!/usr/bin/env -S sed -Ef
+
+# SPDX-FileCopyrightText: 2017, 2018, 2025 Einhard Leichtfuß <alguien@respiranto.de>
+# SPDX-License-Identifier: GPL-3.0-or-later
+
+# Fix/adjust some syntax s.t. the parser (`webfmt`) can work with it (and
+# produce decent output).
+#
+# To be run after `webfilter`, and before `webfmt`.
+#
+
+
+# Restrict to body (skip header).
+/<hw>/,$ {
+
+  # Merge "paragraphs" (delimited by empty lines).
+  #  - The parser has problems with broken lines.
+  #  - Also, this helps with the following s/// comands.
+  /^$/ { p; d; }
+  :a
+  N
+  s/\n(.)/ \1/
+  t a
+
+
+  # Remove book and publ tags in a qau element.
+  #  - The parser fails otherwise.
+  s`(<qau>[^<]*)(<book>|<publ>)([^<]*)(</book>|</publ>)`\1\3`g
+
+
+  # Not accepted by parser.  Both single versions apparently translated in the
+  # same way.
+  s`(<(altname|contr)>)<cref>`\1`g
+  s`</cref>(</(altname|contr)>)`\1`g
+
+  # Not accepted by parser.  <ecol/> tags apparently ignored.
+  s`(<(stype|prod)>)<ecol>`\1`g
+  s`</ecol>(</(stype|prod)>)`\1`g
+
+  # The parser would accept this, but yield a clearly broken result.
+  #  - Debatable which tag pair better to keep.
+  s`<prod>(<col>)`\1`g
+  s`(</col>)</prod>`\1`g
+
+
+  # Restrict <qau/> to the author themself (if extra info long).
+  #  - In the webfilter output, the author info is broken into very short
+  #    lines.
+  #  - This is debatable.
+  s`<qau>([^<]*) (\([^)]{20}[^<]*)</qau>`<qau>\1</qau> \2`g
+
+
+  # Replace, e.g., '(<mcol><col>.+</col>), <col></col>(</mcol>)' -> '\1\2'.
+  s`,?\s+<([a-z]+)></\1>\s*``g
+
+}
+
+
+# vi: ts=2 sw=0 et
