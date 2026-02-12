From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] primus-lib: rename from primusLib
Date: Thu, 12 Feb 2026 04:17:56 +0000
Message-ID: <489665.patch.00122a7d6183@nixpkgs.nixlore.dev>
In-Reply-To: <489665@nixpkgs.nixlore.dev>
References: <489665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489665/commits/00122a7d6183e390b78f84812541a46a07a147cc
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 pkgs/by-name/bu/bumblebee/package.nix  |  2 +-
 pkgs/by-name/pr/primus-lib/package.nix | 69 ++++++++++++++++++++++++++
 pkgs/by-name/pr/primus/package.nix     | 16 +++---
 pkgs/by-name/pr/primusLib/package.nix  | 69 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 5 files changed, 79 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/pr/primus-lib/package.nix
 delete mode 100644 pkgs/by-name/pr/primusLib/package.nix

diff --git a/pkgs/by-name/bu/bumblebee/package.nix b/pkgs/by-name/bu/bumblebee/package.nix
index c1bbb4ae962b..01809953c540 100644
--- a/pkgs/by-name/bu/bumblebee/package.nix
+++ b/pkgs/by-name/bu/bumblebee/package.nix
@@ -159,7 +159,7 @@ stdenv.mkDerivation rec {
     # Don't use a special group, just reuse wheel.
     "CONF_GID=wheel"
     # see #10282
-    #"CONF_PRIMUS_LD_PATH=${primusLibs}"
+    #"CONF_PRIMUS_LD_PATH=${primus-lib}"
   ]
   ++ lib.optionals useNvidia [
     "CONF_LDPATH_NVIDIA=${nvidiaLibs}"
diff --git a/pkgs/by-name/pr/primus-lib/package.nix b/pkgs/by-name/pr/primus-lib/package.nix
new file mode 100644
index 000000000000..9294249a419b
--- /dev/null
+++ b/pkgs/by-name/pr/primus-lib/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  libx11,
+  libGL,
+  linuxPackages,
+  nvidia_x11 ? linuxPackages.nvidia_x11.override { libsOnly = true; },
+  libglvnd,
+}:
+
+let
+  aPackage =
+    if nvidia_x11 == null then
+      libGL
+    else if nvidia_x11.useGLVND then
+      libglvnd
+    else
+      nvidia_x11;
+
+in
+stdenv.mkDerivation {
+  pname = "primus-lib";
+  version = "unstable-2015-04-28";
+
+  src = fetchFromGitHub {
+    owner = "amonakov";
+    repo = "primus";
+    rev = "d1afbf6fce2778c0751eddf19db9882e04f18bfd";
+    sha256 = "118jm57ccawskb8vjq3a9dpa2gh72nxzvx2zk7zknpy0arrdznj1";
+  };
+
+  patches = [
+    # Bump buffer size for long library paths.
+    (fetchpatch {
+      url = "https://github.com/abbradar/primus/commit/2f429e232581c556df4f4bf210aee8a0c99c60b7.patch";
+      sha256 = "1da6ynz7r7x98495i329sf821308j1rpy8prcdraqahz7p4c89nc";
+    })
+  ];
+
+  buildInputs = [
+    libx11
+    libGL
+  ];
+
+  makeFlags = [
+    "LIBDIR=$(out)/lib"
+    "PRIMUS_libGLa=${aPackage}/lib/libGL.so"
+    "PRIMUS_libGLd=${libGL}/lib/libGL.so"
+  ];
+
+  installPhase = ''
+    ln -s $out/lib/libGL.so.1 $out/lib/libGL.so
+  '';
+
+  passthru.glvnd = if nvidia_x11 != null && nvidia_x11.useGLVND then nvidia_x11 else null;
+
+  meta = {
+    description = "Low-overhead client-side GPU offloading";
+    homepage = "https://github.com/amonakov/primus";
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+    ];
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/pr/primus/package.nix b/pkgs/by-name/pr/primus/package.nix
index cb1a886ea962..0f4293694c87 100644
--- a/pkgs/by-name/pr/primus/package.nix
+++ b/pkgs/by-name/pr/primus/package.nix
@@ -7,29 +7,29 @@
   stdenv,
   pkgsi686Linux,
   lib,
-  primusLib,
+  primus-lib,
   writeScriptBin,
   runtimeShell,
-  primusLib_i686 ?
-    if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.primusLib else null,
+  primus-lib_i686 ?
+    if stdenv.hostPlatform.system == "x86_64-linux" then pkgsi686Linux.primus-lib else null,
   useNvidia ? true,
 }:
 
 let
   # We override stdenv in case we need different ABI for libGL
-  primusLib_ = primusLib.override { inherit stdenv; };
-  primusLib_i686_ = primusLib_i686.override { stdenv = pkgsi686Linux.stdenv; };
+  primus-lib_ = primus-lib.override { inherit stdenv; };
+  primus-lib_i686_ = primus-lib_i686.override { stdenv = pkgsi686Linux.stdenv; };
 
-  primus = if useNvidia then primusLib_ else primusLib_.override { nvidia_x11 = null; };
+  primus = if useNvidia then primus-lib_ else primus-lib_.override { nvidia_x11 = null; };
   primus_i686 =
-    if useNvidia then primusLib_i686_ else primusLib_i686_.override { nvidia_x11 = null; };
+    if useNvidia then primus-lib_i686_ else primus-lib_i686_.override { nvidia_x11 = null; };
   ldPath = lib.makeLibraryPath (
     lib.filter (x: x != null) (
       [
         primus
         primus.glvnd
       ]
-      ++ lib.optionals (primusLib_i686 != null) [
+      ++ lib.optionals (primus-lib_i686 != null) [
         primus_i686
         primus_i686.glvnd
       ]
diff --git a/pkgs/by-name/pr/primusLib/package.nix b/pkgs/by-name/pr/primusLib/package.nix
deleted file mode 100644
index 9294249a419b..000000000000
--- a/pkgs/by-name/pr/primusLib/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  libx11,
-  libGL,
-  linuxPackages,
-  nvidia_x11 ? linuxPackages.nvidia_x11.override { libsOnly = true; },
-  libglvnd,
-}:
-
-let
-  aPackage =
-    if nvidia_x11 == null then
-      libGL
-    else if nvidia_x11.useGLVND then
-      libglvnd
-    else
-      nvidia_x11;
-
-in
-stdenv.mkDerivation {
-  pname = "primus-lib";
-  version = "unstable-2015-04-28";
-
-  src = fetchFromGitHub {
-    owner = "amonakov";
-    repo = "primus";
-    rev = "d1afbf6fce2778c0751eddf19db9882e04f18bfd";
-    sha256 = "118jm57ccawskb8vjq3a9dpa2gh72nxzvx2zk7zknpy0arrdznj1";
-  };
-
-  patches = [
-    # Bump buffer size for long library paths.
-    (fetchpatch {
-      url = "https://github.com/abbradar/primus/commit/2f429e232581c556df4f4bf210aee8a0c99c60b7.patch";
-      sha256 = "1da6ynz7r7x98495i329sf821308j1rpy8prcdraqahz7p4c89nc";
-    })
-  ];
-
-  buildInputs = [
-    libx11
-    libGL
-  ];
-
-  makeFlags = [
-    "LIBDIR=$(out)/lib"
-    "PRIMUS_libGLa=${aPackage}/lib/libGL.so"
-    "PRIMUS_libGLd=${libGL}/lib/libGL.so"
-  ];
-
-  installPhase = ''
-    ln -s $out/lib/libGL.so.1 $out/lib/libGL.so
-  '';
-
-  passthru.glvnd = if nvidia_x11 != null && nvidia_x11.useGLVND then nvidia_x11 else null;
-
-  meta = {
-    description = "Low-overhead client-side GPU offloading";
-    homepage = "https://github.com/amonakov/primus";
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    license = lib.licenses.bsd2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..fc2722641131 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1557,6 +1557,7 @@ mapAliases {
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
   presage = throw "presage has been removed, as it has been unmaintained since 2018"; # Added 2025-06-19
   preserves-nim = throw "'preserves-nim' has been removed due to a hostile upstream moving tags and breaking src FODs"; # Added 2025-09-01
+  primusLib = warnAlias "'primusLib' has been renamed to 'primus-lib'" primus-lib; # Added 2026-02-12
   prisma = prisma_7; # Added 2025-12-19
   prisma-engines = prisma-engines_7; # Added 2025-12-19
   private-gpt = throw "'private-gpt' has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2025-07-28
