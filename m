From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dvtm: inline derivation, modernize packaging, add config override
Date: Sun, 23 Aug 2026 15:36:06 +0000
Message-ID: <555779.patch.c7757dbb6a30@nixpkgs.nixlore.dev>
In-Reply-To: <555779@nixpkgs.nixlore.dev>
References: <555779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555779/commits/c7757dbb6a30a5728b48bd9509332b0936e27a85
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace callPackage wrapper with direct stdenv.mkDerivation
- Add __structuredAttrs and strictDeps
- Switch deprecated sha256 → hash for src and patch
- Add customConfig option and inject config.h via postPatch
- Add Darwin-specific CFLAGS for _DARWIN_C_SOURCE
- Ensure terminfo directory exists before running tic
- Add ncurses to nativeBuildInputs and buildInputs
- Define outputs = [ "out" "man" ]
- Refresh meta attributes and platforms
- Remove old dvtm.nix file
---
 pkgs/tools/misc/dvtm/default.nix | 57 ++++++++++++++++++++++++++++----
 pkgs/tools/misc/dvtm/dvtm.nix    | 50 ----------------------------
 2 files changed, 51 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/tools/misc/dvtm/dvtm.nix

diff --git a/pkgs/tools/misc/dvtm/default.nix b/pkgs/tools/misc/dvtm/default.nix
index 0d415bace1a2..1ce9ed020a63 100644
--- a/pkgs/tools/misc/dvtm/default.nix
+++ b/pkgs/tools/misc/dvtm/default.nix
@@ -1,19 +1,64 @@
-{ callPackage, fetchurl }:
-callPackage ./dvtm.nix rec {
+{
+  lib,
+  stdenv,
+  fetchurl,
+  ncurses,
+  customConfig ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "dvtm";
   version = "0.15";
 
   src = fetchurl {
-    url = "https://www.brain-dump.org/projects/dvtm/dvtm-${version}.tar.gz";
-    sha256 = "0475w514b7i3gxk6khy8pfj2gx9l7lv2pwacmq92zn1abv01a84g";
+    url = "https://www.brain-dump.org/projects/dvtm/dvtm-${finalAttrs.version}.tar.gz";
+    hash = "sha256-jyAVwF4q2C8SrkzxKzY9NPUnpLvIw2lmfyOeRULh5RA=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     # https://github.com/martanne/dvtm/pull/69
     # Use self-pipe instead of signal blocking fixes issues on darwin.
     (fetchurl {
       url = "https://github.com/martanne/dvtm/commit/1f1ed664d64603f3f1ce1388571227dc723901b2.patch";
-      sha256 = "1cby8x3ckvhzqa8yxlfrwzgm8wk7yz84kr9psdjr7xwpnca1cqrd";
+      hash = "sha256-LWMWFLOX95Nl0zflSdD3Z3JU3+fZ0e6Rwh/uyUZHfrE=";
     })
   ];
-}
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
diff --git a/pkgs/tools/misc/dvtm/dvtm.nix b/pkgs/tools/misc/dvtm/dvtm.nix
deleted file mode 100644
index fcebb7734b36..000000000000
--- a/pkgs/tools/misc/dvtm/dvtm.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  ncurses,
-  customConfig ? null,
-  pname,
-  version,
-  src,
-  patches ? [ ],
-}:
-stdenv.mkDerivation {
-
-  inherit
-    pname
-    version
-    src
-    patches
-    ;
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
-  prePatch = ''
-    substituteInPlace Makefile \
-      --replace /usr/share/terminfo $out/share/terminfo
-  '';
-
-  makeFlags = [ "PREFIX=$(out)" ];
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  meta = {
-    description = "Dynamic virtual terminal manager";
-    homepage = "http://www.brain-dump.org/projects/dvtm";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
