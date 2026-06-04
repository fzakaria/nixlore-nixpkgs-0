From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] polyml: migrate to by-name
Date: Thu, 04 Jun 2026 14:42:02 +0000
Message-ID: <527992.patch.3a0225ab5097@nixpkgs.nixlore.dev>
In-Reply-To: <527992@nixpkgs.nixlore.dev>
References: <527992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527992/commits/3a0225ab5097d38dc4dfbaef1ae67d1a9eb0e6e2
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f418e625da4d5cdda3e1c72eab2964968ff88f54)
---
 pkgs/by-name/po/polyml/package.nix            | 65 +++++++++++++++++++
 pkgs/development/compilers/polyml/default.nix | 65 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 65 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/po/polyml/package.nix
 delete mode 100644 pkgs/development/compilers/polyml/default.nix

diff --git a/pkgs/by-name/po/polyml/package.nix b/pkgs/by-name/po/polyml/package.nix
new file mode 100644
index 000000000000..be8ff324271f
--- /dev/null
+++ b/pkgs/by-name/po/polyml/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  gmp,
+  libffi,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "polyml";
+  version = "5.9.2";
+
+  src = fetchFromGitHub {
+    owner = "polyml";
+    repo = "polyml";
+    rev = "v${version}";
+    sha256 = "sha256-dHP5XNoLcFIqASfZVWu3MtY3B3H66skEl8ohlwTGyyM=";
+  };
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'AC_FUNC_ALLOCA' "AC_FUNC_ALLOCA
+    AH_TEMPLATE([_Static_assert])
+    AC_DEFINE([_Static_assert], [static_assert])
+    "
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace configure.ac --replace-fail stdc++ c++
+  '';
+
+  buildInputs = [
+    libffi
+    gmp
+  ];
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  configureFlags = [
+    "--enable-shared"
+    "--with-system-libffi"
+    "--with-gmp"
+  ];
+
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+    make check
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Standard ML compiler and interpreter";
+    longDescription = ''
+      Poly/ML is a full implementation of Standard ML.
+    '';
+    homepage = "https://www.polyml.org/";
+    license = lib.licenses.lgpl21;
+    platforms = with lib.platforms; (linux ++ darwin);
+    maintainers = with lib.maintainers; [
+      kovirobi
+    ];
+  };
+}
diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
deleted file mode 100644
index be8ff324271f..000000000000
--- a/pkgs/development/compilers/polyml/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  gmp,
-  libffi,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "polyml";
-  version = "5.9.2";
-
-  src = fetchFromGitHub {
-    owner = "polyml";
-    repo = "polyml";
-    rev = "v${version}";
-    sha256 = "sha256-dHP5XNoLcFIqASfZVWu3MtY3B3H66skEl8ohlwTGyyM=";
-  };
-
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail 'AC_FUNC_ALLOCA' "AC_FUNC_ALLOCA
-    AH_TEMPLATE([_Static_assert])
-    AC_DEFINE([_Static_assert], [static_assert])
-    "
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure.ac --replace-fail stdc++ c++
-  '';
-
-  buildInputs = [
-    libffi
-    gmp
-  ];
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  configureFlags = [
-    "--enable-shared"
-    "--with-system-libffi"
-    "--with-gmp"
-  ];
-
-  doCheck = true;
-
-  checkPhase = ''
-    runHook preCheck
-    make check
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "Standard ML compiler and interpreter";
-    longDescription = ''
-      Poly/ML is a full implementation of Standard ML.
-    '';
-    homepage = "https://www.polyml.org/";
-    license = lib.licenses.lgpl21;
-    platforms = with lib.platforms; (linux ++ darwin);
-    maintainers = with lib.maintainers; [
-      kovirobi
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bac6cb176e28..0855c2565883 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5744,7 +5744,6 @@ with pkgs;
   php85Extensions = recurseIntoAttrs php85.extensions;
   php85Packages = recurseIntoAttrs php85.packages;
 
-  polyml = callPackage ../development/compilers/polyml { };
   polyml56 = callPackage ../development/compilers/polyml/5.6.nix { };
   polyml57 = callPackage ../development/compilers/polyml/5.7.nix { };
 
