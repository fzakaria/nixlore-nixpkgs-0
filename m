From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dvtm-unstable: migrate to by-name
Date: Sun, 23 Aug 2026 15:36:05 +0000
Message-ID: <555779.patch.f8b5aeb9b682@nixpkgs.nixlore.dev>
In-Reply-To: <555779@nixpkgs.nixlore.dev>
References: <555779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555779/commits/f8b5aeb9b68229242e14c367ba9b1eb139dfeeab
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvtm-unstable/package.nix | 72 +++++++++++++++++++++++
 pkgs/tools/misc/dvtm/unstable.nix         | 72 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 72 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/by-name/dv/dvtm-unstable/package.nix
 delete mode 100644 pkgs/tools/misc/dvtm/unstable.nix

diff --git a/pkgs/by-name/dv/dvtm-unstable/package.nix b/pkgs/by-name/dv/dvtm-unstable/package.nix
new file mode 100644
index 000000000000..f5e1d4502aa9
--- /dev/null
+++ b/pkgs/by-name/dv/dvtm-unstable/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchpatch,
+  fetchzip,
+  ncurses,
+  customConfig ? null,
+}:
+
+let
+  rev = "7bcf43f8dbd5c4a67ec573a1248114caa75fa3c2";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dvtm-unstable";
+  version = "0.15-unstable-2021-03-09";
+
+  src = fetchzip {
+    urls = [
+      "https://github.com/martanne/dvtm/archive/${rev}.tar.gz"
+      "https://git.sr.ht/~martanne/dvtm/archive/${rev}.tar.gz"
+    ];
+    hash = "sha256-UtkNsW0mvLfbPSAIIZ1yvX9xzIDtiBeXCjhN2R8JhDc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # https://github.com/martanne/dvtm/pull/69
+    # Use self-pipe instead of signal blocking fixes issues on darwin.
+    (fetchpatch {
+      name = "use-self-pipe-fix-darwin";
+      url = "https://github.com/martanne/dvtm/commit/1f1ed664d64603f3f1ce1388571227dc723901b2.patch";
+      hash = "sha256-69L4w5vPZfAzBnGDmwW4cB44VAtbECICxmaHdfScQ5I=";
+    })
+  ];
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    CFLAGS = "-D_DARWIN_C_SOURCE";
+  };
+
+  postPatch = lib.optionalString (customConfig != null) ''
+    cp ${builtins.toFile "config.h" customConfig} ./config.h
+  '';
+
+  nativeBuildInputs = [ ncurses ];
+  buildInputs = [ ncurses ];
+
+  # 'tic' does not reliably create the target directory, so we make it first
+  preInstall = ''
+    mkdir -p $out/share/terminfo
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "TERMINFO=$(out)/share/terminfo"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta = {
+    description = "Dynamic virtual terminal manager";
+    homepage = "https://www.brain-dump.org/projects/dvtm";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "dvtm";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/tools/misc/dvtm/unstable.nix b/pkgs/tools/misc/dvtm/unstable.nix
deleted file mode 100644
index f5e1d4502aa9..000000000000
--- a/pkgs/tools/misc/dvtm/unstable.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchpatch,
-  fetchzip,
-  ncurses,
-  customConfig ? null,
-}:
-
-let
-  rev = "7bcf43f8dbd5c4a67ec573a1248114caa75fa3c2";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dvtm-unstable";
-  version = "0.15-unstable-2021-03-09";
-
-  src = fetchzip {
-    urls = [
-      "https://github.com/martanne/dvtm/archive/${rev}.tar.gz"
-      "https://git.sr.ht/~martanne/dvtm/archive/${rev}.tar.gz"
-    ];
-    hash = "sha256-UtkNsW0mvLfbPSAIIZ1yvX9xzIDtiBeXCjhN2R8JhDc=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  patches = [
-    # https://github.com/martanne/dvtm/pull/69
-    # Use self-pipe instead of signal blocking fixes issues on darwin.
-    (fetchpatch {
-      name = "use-self-pipe-fix-darwin";
-      url = "https://github.com/martanne/dvtm/commit/1f1ed664d64603f3f1ce1388571227dc723901b2.patch";
-      hash = "sha256-69L4w5vPZfAzBnGDmwW4cB44VAtbECICxmaHdfScQ5I=";
-    })
-  ];
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    CFLAGS = "-D_DARWIN_C_SOURCE";
-  };
-
-  postPatch = lib.optionalString (customConfig != null) ''
-    cp ${builtins.toFile "config.h" customConfig} ./config.h
-  '';
-
-  nativeBuildInputs = [ ncurses ];
-  buildInputs = [ ncurses ];
-
-  # 'tic' does not reliably create the target directory, so we make it first
-  preInstall = ''
-    mkdir -p $out/share/terminfo
-  '';
-
-  makeFlags = [
-    "PREFIX=$(out)"
-    "TERMINFO=$(out)/share/terminfo"
-  ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  meta = {
-    description = "Dynamic virtual terminal manager";
-    homepage = "https://www.brain-dump.org/projects/dvtm";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "dvtm";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 979e2f3bd7d1..32720517f02e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1820,8 +1820,6 @@ with pkgs;
     # customConfig = builtins.readFile ./dvtm.config.h;
   };
 
-  dvtm-unstable = callPackage ../tools/misc/dvtm/unstable.nix { };
-
   rocmPackages = recurseIntoAttrs (callPackage ../development/rocm-modules { });
 
   tsm-client-withGui = callPackage ../by-name/ts/tsm-client/package.nix { enableGui = true; };
