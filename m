From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] ape,apeClex: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:07 +0000
Message-ID: <514031.patch.11816e4dec5c@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/11816e4dec5cf79d1c549d092fa0377f8dd4417f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ape/apeclex.nix | 15 --------
 pkgs/applications/misc/ape/default.nix | 52 --------------------------
 pkgs/by-name/ap/ape/apeclex.nix        | 15 ++++++++
 pkgs/by-name/ap/ape/package.nix        | 52 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  3 +-
 5 files changed, 68 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/misc/ape/apeclex.nix
 delete mode 100644 pkgs/applications/misc/ape/default.nix
 create mode 100644 pkgs/by-name/ap/ape/apeclex.nix
 create mode 100644 pkgs/by-name/ap/ape/package.nix

diff --git a/pkgs/applications/misc/ape/apeclex.nix b/pkgs/applications/misc/ape/apeclex.nix
deleted file mode 100644
index 1f59e8dcf0af..000000000000
--- a/pkgs/applications/misc/ape/apeclex.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{
-  lib,
-  attemptoClex,
-  callPackage,
-}:
-
-callPackage ./. {
-  pname = "ape-clex";
-  lexiconPath = "${attemptoClex}/clex_lexicon.pl";
-  description = "Parser for Attempto Controlled English (ACE) with a large lexicon (~100,000 entries)";
-  license = with lib.licenses; [
-    lgpl3
-    gpl3
-  ];
-}
diff --git a/pkgs/applications/misc/ape/default.nix b/pkgs/applications/misc/ape/default.nix
deleted file mode 100644
index b8af52d2aa47..000000000000
--- a/pkgs/applications/misc/ape/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  stdenv,
-  swi-prolog,
-  makeWrapper,
-  fetchFromGitHub,
-  lexiconPath ? "prolog/lexicon/clex_lexicon.pl",
-  pname ? "ape",
-  description ? "Parser for Attempto Controlled English (ACE)",
-  license ? lib.licenses.lgpl3,
-}:
-
-stdenv.mkDerivation {
-  inherit pname;
-  version = "2019-08-10";
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ swi-prolog ];
-
-  src = fetchFromGitHub {
-    owner = "Attempto";
-    repo = "APE";
-    rev = "113b81621262d7a395779465cb09397183e6f74c";
-    sha256 = "0xyvna2fbr18hi5yvm0zwh77q02dfna1g4g53z9mn2rmlfn2mhjh";
-  };
-
-  patchPhase = ''
-    # We move the file first to avoid "same file" error in the default case
-    cp ${lexiconPath} new_lexicon.pl
-    rm prolog/lexicon/clex_lexicon.pl
-    cp new_lexicon.pl prolog/lexicon/clex_lexicon.pl
-  '';
-
-  buildPhase = ''
-    make SHELL=${stdenv.shell} build
-  '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp ape.exe $out
-    makeWrapper $out/ape.exe $out/bin/ape --add-flags ace
-  '';
-
-  meta = {
-    description = description;
-    homepage = "https://github.com/Attempto/APE";
-    license = license;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ yrashk ];
-    mainProgram = "ape";
-  };
-}
diff --git a/pkgs/by-name/ap/ape/apeclex.nix b/pkgs/by-name/ap/ape/apeclex.nix
new file mode 100644
index 000000000000..267f8d8037e1
--- /dev/null
+++ b/pkgs/by-name/ap/ape/apeclex.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  attemptoClex,
+  callPackage,
+}:
+
+callPackage ./package.nix {
+  pname = "ape-clex";
+  lexiconPath = "${attemptoClex}/clex_lexicon.pl";
+  description = "Parser for Attempto Controlled English (ACE) with a large lexicon (~100,000 entries)";
+  license = with lib.licenses; [
+    lgpl3
+    gpl3
+  ];
+}
diff --git a/pkgs/by-name/ap/ape/package.nix b/pkgs/by-name/ap/ape/package.nix
new file mode 100644
index 000000000000..b8af52d2aa47
--- /dev/null
+++ b/pkgs/by-name/ap/ape/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  stdenv,
+  swi-prolog,
+  makeWrapper,
+  fetchFromGitHub,
+  lexiconPath ? "prolog/lexicon/clex_lexicon.pl",
+  pname ? "ape",
+  description ? "Parser for Attempto Controlled English (ACE)",
+  license ? lib.licenses.lgpl3,
+}:
+
+stdenv.mkDerivation {
+  inherit pname;
+  version = "2019-08-10";
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ swi-prolog ];
+
+  src = fetchFromGitHub {
+    owner = "Attempto";
+    repo = "APE";
+    rev = "113b81621262d7a395779465cb09397183e6f74c";
+    sha256 = "0xyvna2fbr18hi5yvm0zwh77q02dfna1g4g53z9mn2rmlfn2mhjh";
+  };
+
+  patchPhase = ''
+    # We move the file first to avoid "same file" error in the default case
+    cp ${lexiconPath} new_lexicon.pl
+    rm prolog/lexicon/clex_lexicon.pl
+    cp new_lexicon.pl prolog/lexicon/clex_lexicon.pl
+  '';
+
+  buildPhase = ''
+    make SHELL=${stdenv.shell} build
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ape.exe $out
+    makeWrapper $out/ape.exe $out/bin/ape --add-flags ace
+  '';
+
+  meta = {
+    description = description;
+    homepage = "https://github.com/Attempto/APE";
+    license = license;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ yrashk ];
+    mainProgram = "ape";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index abcab84e7a1c..83d51e990a04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11587,8 +11587,7 @@ with pkgs;
 
   xml2rfc = with python3Packages; toPythonApplication xml2rfc;
 
-  ape = callPackage ../applications/misc/ape { };
-  apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
+  apeClex = callPackage ../by-name/ap/ape/apeclex.nix { };
 
   # Unix tools
   unixtools = recurseIntoAttrs (callPackages ./unixtools.nix { });
