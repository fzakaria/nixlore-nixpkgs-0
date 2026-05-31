From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonDocs: init at 3.14, add panicgh as maintainer
Date: Sun, 31 May 2026 23:54:53 +0000
Message-ID: <526551.patch.2f031afd374e@nixpkgs.nixlore.dev>
In-Reply-To: <526551@nixpkgs.nixlore.dev>
References: <526551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526551/commits/2f031afd374e56b1abee2dbc953283c213796c54
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/cpython/docs/3.14-html.nix         | 26 ++++++++++++++
 .../python/cpython/docs/3.14-pdf-a4.nix       | 26 ++++++++++++++
 .../python/cpython/docs/3.14-texinfo.nix      | 26 ++++++++++++++
 .../python/cpython/docs/3.14-text.nix         | 26 ++++++++++++++
 .../python/cpython/docs/default.nix           | 12 +++++++
 .../python/cpython/docs/generate.sh           | 34 ++++++++++++-------
 .../python/cpython/docs/template-info.nix     | 10 ++++--
 .../python/cpython/docs/template.nix          | 10 ++++--
 8 files changed, 153 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.14-pdf-a4.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
 create mode 100644 pkgs/development/interpreters/python/cpython/docs/3.14-text.nix

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
new file mode 100644
index 000000000000..ce89782f261f
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
@@ -0,0 +1,26 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "python314-docs-html";
+  version = "3.14";
+
+  src = fetchurl {
+    url = "https://docs.python.org/3.14/archives/python-3.14-docs-html.tar.bz2";
+    sha256 = "0igikxq71zqyps8swfib4rwfi81vgvi4fdc6j4sz3x1981nh4j3v";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python314
+    cp -R ./ $out/share/doc/python314/html
+  '';
+  meta = {
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-pdf-a4.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-pdf-a4.nix
new file mode 100644
index 000000000000..5b55b8f3fd04
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-pdf-a4.nix
@@ -0,0 +1,26 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "python314-docs-pdf-a4";
+  version = "3.14";
+
+  src = fetchurl {
+    url = "https://docs.python.org/3.14/archives/python-3.14-docs-pdf-a4.tar.bz2";
+    sha256 = "0nb69h3wz2vixf80alh9x8fafz3ipq2hdrxccj8vp8vvrcqna75y";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python314
+    cp -R ./ $out/share/doc/python314/pdf-a4
+  '';
+  meta = {
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
new file mode 100644
index 000000000000..53b3070d51c1
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
@@ -0,0 +1,26 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "python314-docs-texinfo";
+  version = "3.14";
+
+  src = fetchurl {
+    url = "https://docs.python.org/3.14/archives/python-3.14-docs-texinfo.tar.bz2";
+    sha256 = "0r89zg2dzh90iv3qff9rx0ckfsds8hin5z53ai31cchxhglg4b8s";
+  };
+  installPhase = ''
+    mkdir -p $out/share/info
+    cp ./python.info $out/share/info
+  '';
+  meta = {
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
new file mode 100644
index 000000000000..201325e4760c
--- /dev/null
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
@@ -0,0 +1,26 @@
+# This file was generated and will be overwritten by ./generate.sh
+
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
+
+stdenv.mkDerivation {
+  pname = "python314-docs-text";
+  version = "3.14";
+
+  src = fetchurl {
+    url = "https://docs.python.org/3.14/archives/python-3.14-docs-text.tar.bz2";
+    sha256 = "1w8zl9pymsfviiw7iqz86liwnvfh1093syk3vkpvsdmvsa9acwyf";
+  };
+  installPhase = ''
+    mkdir -p $out/share/doc/python314
+    cp -R ./ $out/share/doc/python314/text
+  '';
+  meta = {
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
+  };
+}
diff --git a/pkgs/development/interpreters/python/cpython/docs/default.nix b/pkgs/development/interpreters/python/cpython/docs/default.nix
index d5cc62a92120..341b30774b68 100644
--- a/pkgs/development/interpreters/python/cpython/docs/default.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/default.nix
@@ -11,12 +11,18 @@ let
       python310 = import ./3.10-html.nix {
         inherit stdenv fetchurl lib;
       };
+      python314 = import ./3.14-html.nix {
+        inherit stdenv fetchurl lib;
+      };
     };
     pdf_a4 = {
       recurseForDerivations = true;
       python310 = import ./3.10-pdf-a4.nix {
         inherit stdenv fetchurl lib;
       };
+      python314 = import ./3.14-pdf-a4.nix {
+        inherit stdenv fetchurl lib;
+      };
     };
     pdf_letter = {
       recurseForDerivations = true;
@@ -29,12 +35,18 @@ let
       python310 = import ./3.10-text.nix {
         inherit stdenv fetchurl lib;
       };
+      python314 = import ./3.14-text.nix {
+        inherit stdenv fetchurl lib;
+      };
     };
     texinfo = {
       recurseForDerivations = true;
       python310 = import ./3.10-texinfo.nix {
         inherit stdenv fetchurl lib;
       };
+      python314 = import ./3.14-texinfo.nix {
+        inherit stdenv fetchurl lib;
+      };
     };
   };
 in
diff --git a/pkgs/development/interpreters/python/cpython/docs/generate.sh b/pkgs/development/interpreters/python/cpython/docs/generate.sh
index 46db4d87d7f6..fcc9d7b0b715 100755
--- a/pkgs/development/interpreters/python/cpython/docs/generate.sh
+++ b/pkgs/development/interpreters/python/cpython/docs/generate.sh
@@ -2,25 +2,29 @@
 
 cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
 
-TYPES="html pdf-a4 pdf-letter text texinfo"
-URL=http://www.python.org/ftp/python/doc/VERSION/python-VERSION-docs-TYPE.tar.bz2
-VERSIONS=$(for major in 2 3; do curl https://docs.python.org/$major/archives/ 2>/dev/null | perl -l -n -e'/<a href="python-([23].[0-9]+.[0-9]+)-docs-html.tar.bz2/ && print $1' | tail -n 1; done)
+TYPES="html pdf-a4 text texinfo"
+URL=https://docs.python.org/VERSION/archives/python-VERSION-docs-TYPE.tar.bz2
+VERSIONS=$(for major in 3; do curl https://docs.python.org/$major/archives/ 2>/dev/null | perl -l -n -e'/<a href="python-([23].[0-9]+(.[0-9]+)?)-docs-html.tar.bz2/ && print $1' | tail -n 1; done)
 echo "Generating expressions for:
 ${VERSIONS}
 "
 
 
 cat >default.nix <<EOF
-{ stdenv, fetchurl, lib }:
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
 
 let
-pythonDocs = {
+  pythonDocs = {
 EOF
 
 for type in $TYPES; do
     cat >>default.nix <<EOF
-  ${type/-/_} = {
-    recurseForDerivations = true;
+    ${type/-/_} = {
+      recurseForDerivations = true;
 EOF
 
     for version in $VERSIONS; do
@@ -39,7 +43,7 @@ EOF
         hash=
         if [ -e ${outfile} ]; then
             currentversion=$(grep "url =" ${outfile} |cut -d/ -f7)
-            if [ ${version} = ${currentversion} ]; then
+            if [ "${version}" = "${currentversion}" ]; then
                 hash=$(grep sha256 ${outfile} | cut -d'"' -f2)
             fi
         fi
@@ -57,15 +61,19 @@ EOF
 
         attrname=python${major}${minor}
         cat >>default.nix <<EOF
-    ${attrname} = import ./${major}.${minor}-${type}.nix {
-      inherit stdenv fetchurl lib;
-    };
+      ${attrname} = import ./${major}.${minor}-${type}.nix {
+        inherit stdenv fetchurl lib;
+      };
 EOF
 
         echo "done."
         echo
     done
-    echo "  };" >> default.nix
+    echo "    };" >> default.nix
 done
 
-echo "}; in pythonDocs" >> default.nix
+cat >>default.nix <<EOF
+  };
+in
+pythonDocs
+EOF
diff --git a/pkgs/development/interpreters/python/cpython/docs/template-info.nix b/pkgs/development/interpreters/python/cpython/docs/template-info.nix
index f1551e1f61ef..01e65f101f59 100644
--- a/pkgs/development/interpreters/python/cpython/docs/template-info.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/template-info.nix
@@ -1,6 +1,10 @@
 # This file was generated and will be overwritten by ./generate.sh
 
-{ stdenv, fetchurl }:
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
 
 stdenv.mkDerivation {
   pname = "pythonMAJORMINOR-docs-TYPE";
@@ -15,6 +19,8 @@ stdenv.mkDerivation {
     cp ./python.info $out/share/info
   '';
   meta = {
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
   };
 }
diff --git a/pkgs/development/interpreters/python/cpython/docs/template.nix b/pkgs/development/interpreters/python/cpython/docs/template.nix
index adf64ddd6224..fcb48c50c9bc 100644
--- a/pkgs/development/interpreters/python/cpython/docs/template.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/template.nix
@@ -1,6 +1,10 @@
 # This file was generated and will be overwritten by ./generate.sh
 
-{ stdenv, fetchurl }:
+{
+  stdenv,
+  fetchurl,
+  lib,
+}:
 
 stdenv.mkDerivation {
   pname = "pythonMAJORMINOR-docs-TYPE";
@@ -15,6 +19,8 @@ stdenv.mkDerivation {
     cp -R ./ $out/share/doc/pythonMAJORMINOR/TYPE
   '';
   meta = {
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      panicgh
+    ];
   };
 }
