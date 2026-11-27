From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sabnzbd: use buildPythonApplication
Date: Fri, 27 Nov 2026 19:39:17 +0000
Message-ID: <594319.patch.fb04200162be@nixpkgs.nixlore.dev>
In-Reply-To: <594319@nixpkgs.nixlore.dev>
References: <594319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594319/commits/fb04200162beebd3ed8e6b1d698ef429ce4882fd
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.1-Sol high
---
 pkgs/by-name/sa/sabnzbd/package.nix | 117 +++++++++++++++-------------
 1 file changed, 62 insertions(+), 55 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index 4f3d55d93fab..9cdd9565d4b5 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -1,10 +1,9 @@
 {
   lib,
-  stdenv,
   coreutils,
   fetchFromGitHub,
   fetchPypi,
-  python3,
+  python3Packages,
   par2cmdline-turbo,
   unzip,
   unrar,
@@ -18,54 +17,6 @@ let
   sabctoolsVersion = "9.6.3";
   sabctoolsHash = "sha256-+qzSDV7JER45yBMmyh5Jor4rJLlcE8KPguPnrBmMkSk=";
 
-  pythonEnv = python3.withPackages (
-    ps: with ps; [
-      apprise
-      babelfish
-      cffi
-      chardet
-      cheroot
-      cherrypy
-      configobj
-      cryptography
-      ct3
-      feedparser
-      guessit
-      hachoir
-      jaraco-classes
-      jaraco-collections
-      jaraco-context
-      jaraco-functools
-      jaraco-text
-      more-itertools
-      notify2
-      orjson
-      portend
-      puremagic
-      pycparser
-      pysocks
-      python-dateutil
-      pytz
-      rarfile
-      rebulk
-      # sabnzbd requires a specific version of sabctools
-      (sabctools.overridePythonAttrs (old: {
-        version = sabctoolsVersion;
-        src = fetchPypi {
-          pname = "sabctools";
-          version = sabctoolsVersion;
-          hash = sabctoolsHash;
-        };
-        # sabctools switched to scikit-build-core in 9.7.0
-        build-system = [ setuptools ];
-      }))
-      sabyenc3
-      sgmllib3k
-      six
-      tempora
-      zc-lockfile
-    ]
-  );
   path = lib.makeBinPath [
     coreutils
     par2cmdline-turbo
@@ -75,9 +26,11 @@ let
     util-linux
   ];
 in
-stdenv.mkDerivation rec {
+python3Packages.buildPythonApplication rec {
   version = "5.1.3";
   pname = "sabnzbd";
+  # Upstream's pyproject.toml only configures development tools.
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "sabnzbd";
@@ -87,7 +40,55 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ pythonEnv ];
+
+  dependencies = with python3Packages; [
+    apprise
+    babelfish
+    cffi
+    chardet
+    cheroot
+    cherrypy
+    configobj
+    cryptography
+    ct3
+    feedparser
+    guessit
+    hachoir
+    jaraco-classes
+    jaraco-collections
+    jaraco-context
+    jaraco-functools
+    jaraco-text
+    more-itertools
+    notify2
+    orjson
+    portend
+    puremagic
+    pycparser
+    pysocks
+    python-dateutil
+    pytz
+    rarfile
+    rebulk
+    # sabnzbd requires a specific version of sabctools
+    (sabctools.overridePythonAttrs (old: {
+      version = sabctoolsVersion;
+      src = fetchPypi {
+        pname = "sabctools";
+        version = sabctoolsVersion;
+        hash = sabctoolsHash;
+      };
+      # sabctools switched to scikit-build-core in 9.7.0
+      build-system = [ setuptools ];
+    }))
+    sabyenc3
+    sgmllib3k
+    six
+    tempora
+    zc-lockfile
+  ];
+
+  doCheck = false;
 
   installPhase = ''
     runHook preInstall
@@ -95,13 +96,19 @@ stdenv.mkDerivation rec {
     mkdir -p $out
     cp -R * $out/
     mkdir $out/bin
-    echo "${pythonEnv}/bin/python $out/SABnzbd.py \$*" > $out/bin/sabnzbd
-    chmod +x $out/bin/sabnzbd
-    wrapProgram $out/bin/sabnzbd --set PATH ${path}
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/sabnzbd \
+      --add-flags "$out/SABnzbd.py" \
+      --set PATH ${path}
 
     runHook postInstall
   '';
 
+  # Keep the entry point next to its data files without wrapping importable modules.
+  postFixup = ''
+    buildPythonPath "$out"
+    patchPythonScript "$out/SABnzbd.py"
+  '';
+
   passthru = {
     tests.smoke-test = nixosTests.sabnzbd;
     updateScript = ./update.sh;
