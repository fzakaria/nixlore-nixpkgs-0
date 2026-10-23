From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tkgl: rename to tclPackages.tkgl
Date: Fri, 23 Oct 2026 03:41:51 +0000
Message-ID: <577646.patch.f318e6d3a0b4@nixpkgs.nixlore.dev>
In-Reply-To: <577646@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646/commits/f318e6d3a0b4464e6a757d2cb8b31397a4e56ea9
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkgl/package.nix              | 54 -------------------
 .../tcl-modules/by-name/tk/tkgl/package.nix   | 54 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 58 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/by-name/tk/tkgl/package.nix
 create mode 100644 pkgs/development/tcl-modules/by-name/tk/tkgl/package.nix

diff --git a/pkgs/by-name/tk/tkgl/package.nix b/pkgs/by-name/tk/tkgl/package.nix
deleted file mode 100644
index 915df735331b..000000000000
--- a/pkgs/by-name/tk/tkgl/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  tcl,
-  fetchFromGitHub,
-  autoreconfHook,
-  tk,
-  libGL,
-}:
-
-tcl.mkTclDerivation {
-  pname = "tkgl";
-  version = "1.2.1-unstable-2026-01-07";
-
-  src = fetchFromGitHub {
-    owner = "3-manifolds";
-    repo = "TkGL";
-    rev = "e47636bc56f02ddca503f98abc65e31a0f0f0a7c";
-    hash = "sha256-Y5NIKWUjbtVn9qiVzc8TsKCm4M3KbNPiBjVTBWf7ALA=";
-  };
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure.ac \
-      --replace-fail "-arch x86_64 -arch arm64" ""
-  '';
-
-  configureFlags = [
-    "--with-tk=${lib.getLib tk}/lib"
-    "--with-tkinclude=${lib.getDev tk}/include"
-  ];
-
-  installTargets = [
-    "install-lib-binaries"
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-  ];
-
-  buildInputs = [
-    tk
-    libGL
-  ];
-
-  meta = {
-    description = "OpenGL drawing surface for Tk 8 and 9";
-    homepage = "https://github.com/3-manifolds/TkGL";
-    license = lib.licenses.tcltk;
-    maintainers = with lib.maintainers; [
-      noiioiu
-      alejo7797
-    ];
-  };
-}
diff --git a/pkgs/development/tcl-modules/by-name/tk/tkgl/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkgl/package.nix
new file mode 100644
index 000000000000..43b4b7c29fe2
--- /dev/null
+++ b/pkgs/development/tcl-modules/by-name/tk/tkgl/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  tcl,
+  fetchFromGitHub,
+  autoreconfHook,
+  tk,
+  libGL,
+}:
+
+tcl.mkTclDerivation {
+  pname = "tkgl";
+  version = "1.2.1-unstable-2026-01-07";
+
+  src = fetchFromGitHub {
+    owner = "3-manifolds";
+    repo = "TkGL";
+    rev = "e47636bc56f02ddca503f98abc65e31a0f0f0a7c";
+    hash = "sha256-Y5NIKWUjbtVn9qiVzc8TsKCm4M3KbNPiBjVTBWf7ALA=";
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace configure.ac \
+      --replace-fail "-arch x86_64 -arch arm64" ""
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    tk
+    libGL
+  ];
+
+  configureFlags = [
+    "--with-tk=${lib.getLib tk}/lib"
+    "--with-tkinclude=${lib.getDev tk}/include"
+  ];
+
+  installTargets = [
+    "install-lib-binaries"
+  ];
+
+  meta = {
+    description = "OpenGL drawing surface for Tk 8 and 9";
+    homepage = "https://github.com/3-manifolds/TkGL";
+    license = lib.licenses.tcltk;
+    maintainers = with lib.maintainers; [
+      noiioiu
+      alejo7797
+    ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 37d941d71e0d..b9e05eecbfdc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2656,6 +2656,7 @@ mapAliases {
   tk-8_5 = throw "'tk-8_5' has been removed, as Tk 8.5 is end-of-life and nothing needed it any more"; # Added 2026-08-22
   tkcvs = throw "'tkcvs' has been renamed to/replaced by 'tkrev'"; # Converted to throw 2025-10-27
   tkgate = throw "'tkgate' has been removed as it is unmaintained"; # Added 2025-05-17
+  tkgl = warnAlias "'tkgl' has been renamed to/replaced by 'tclPackages.tkgl'" tclPackages.tkgl; # Added 2026-10-24
   tkimg = throw "'tkimg' has been renamed to/replaced by 'tclPackages.tkimg'"; # Converted to throw 2025-10-27
   tla = throw "'tla' has been removed as it is broken and unmaintained. Please use 'breezy' instead"; # Added 2026-04-23
   tlaplusToolbox = tlaplus-toolbox; # Added 2025-08-21
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 533643d23947..45935c6f300b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20930,7 +20930,9 @@ self: super: with self; {
         tk = if pythonAtLeast "3.14" then pkgs.tk-9_0 else pkgs.tk-8_6;
       };
 
-  tkinter-gl = callPackage ../development/python-modules/tkinter-gl { };
+  tkinter-gl = callPackage ../development/python-modules/tkinter-gl {
+    inherit (pkgs.tclPackages) tkgl;
+  };
 
   tld = callPackage ../development/python-modules/tld { };
 
