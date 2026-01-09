From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quartz-wm: move to by-name
Date: Fri, 09 Jan 2026 18:49:13 +0000
Message-ID: <478489.patch.d4187aa7a080@nixpkgs.nixlore.dev>
In-Reply-To: <478489@nixpkgs.nixlore.dev>
References: <478489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478489/commits/d4187aa7a080f9e34f831cd1f35c26e5e138715a
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quartz-wm/package.nix  | 47 ++++++++++++++++++++++++++
 pkgs/servers/x11/quartz-wm/default.nix | 47 --------------------------
 pkgs/top-level/all-packages.nix        |  4 ---
 3 files changed, 47 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/qu/quartz-wm/package.nix
 delete mode 100644 pkgs/servers/x11/quartz-wm/default.nix

diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
new file mode 100644
index 000000000000..65b3708a7f1b
--- /dev/null
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  clangStdenv,
+  fetchgit,
+  autoreconfHook,
+  pixman,
+  pkg-config,
+  util-macros,
+  libXinerama,
+  libAppleWM,
+  xorgproto,
+  libXrandr,
+  libXext,
+}:
+
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "quartz-wm";
+  version = "1.3.2";
+
+  src = fetchgit {
+    url = "https://gitlab.freedesktop.org/xorg/app/quartz-wm.git";
+    tag = "quartz-wm-${finalAttrs.version}";
+    hash = "sha256-1+KZNeR4Gq2uWBHTN53PTITHuly1Z4buR+grzdVNwhs=";
+  };
+
+  configureFlags = [ "--enable-xplugin-dock-support" ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    util-macros
+  ];
+  buildInputs = [
+    libXinerama
+    libAppleWM
+    xorgproto
+    libXrandr
+    libXext
+    pixman
+  ];
+
+  meta = {
+    license = lib.licenses.apple-psl20;
+    platforms = lib.platforms.darwin;
+    maintainers = [ ];
+    mainProgram = "quartz-wm";
+  };
+})
diff --git a/pkgs/servers/x11/quartz-wm/default.nix b/pkgs/servers/x11/quartz-wm/default.nix
deleted file mode 100644
index 185cf1831f5a..000000000000
--- a/pkgs/servers/x11/quartz-wm/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  pixman,
-  pkg-config,
-  util-macros,
-  libXinerama,
-  libAppleWM,
-  xorgproto,
-  libXrandr,
-  libXext,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "quartz-wm";
-  version = "1.3.2";
-
-  src = fetchgit {
-    url = "https://gitlab.freedesktop.org/xorg/app/quartz-wm.git";
-    tag = "quartz-wm-${finalAttrs.version}";
-    hash = "sha256-1+KZNeR4Gq2uWBHTN53PTITHuly1Z4buR+grzdVNwhs=";
-  };
-
-  configureFlags = [ "--enable-xplugin-dock-support" ];
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    util-macros
-  ];
-  buildInputs = [
-    libXinerama
-    libAppleWM
-    xorgproto
-    libXrandr
-    libXext
-    pixman
-  ];
-
-  meta = {
-    license = lib.licenses.apple-psl20;
-    platforms = lib.platforms.darwin;
-    maintainers = [ ];
-    mainProgram = "quartz-wm";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e704db93c5e6..19b97af60743 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9426,10 +9426,6 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
-  quartz-wm = callPackage ../servers/x11/quartz-wm {
-    stdenv = clangStdenv;
-  };
-
   xorg =
     let
       # Use `lib.callPackageWith __splicedPackages` rather than plain `callPackage`
