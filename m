From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dvtm-unstable: inline unstable derivation and modernize packaging
Date: Sun, 23 Aug 2026 15:36:04 +0000
Message-ID: <555779.patch.ef85bd2acb98@nixpkgs.nixlore.dev>
In-Reply-To: <555779@nixpkgs.nixlore.dev>
References: <555779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555779/commits/ef85bd2acb98a0e3fdf6175a74ed788780c1b90e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace callPackage wrapper with direct stdenv.mkDerivation
- Add __structuredAttrs and strictDeps
- Add customConfig option and inject config.h via postPatch
- Update patches and source to use `hash` instead of deprecated `sha256`
- Add Darwin-specific CFLAGS for _DARWIN_C_SOURCE
- Ensure terminfo directory exists before running tic
- Add ncurses to nativeBuildInputs and buildInputs
- Define outputs = [ "out" "man" ]
- Refresh meta attributes and platforms
---
 pkgs/tools/misc/dvtm/unstable.nix | 49 ++++++++++++++++++++++++++++---
 1 file changed, 45 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/dvtm/unstable.nix b/pkgs/tools/misc/dvtm/unstable.nix
index 61e0508e8ea4..f5e1d4502aa9 100644
--- a/pkgs/tools/misc/dvtm/unstable.nix
+++ b/pkgs/tools/misc/dvtm/unstable.nix
@@ -1,13 +1,16 @@
 {
-  callPackage,
+  lib,
+  stdenv,
   fetchpatch,
   fetchzip,
+  ncurses,
+  customConfig ? null,
 }:
 
 let
   rev = "7bcf43f8dbd5c4a67ec573a1248114caa75fa3c2";
 in
-callPackage ./dvtm.nix {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dvtm-unstable";
   version = "0.15-unstable-2021-03-09";
 
@@ -19,13 +22,51 @@ callPackage ./dvtm.nix {
     hash = "sha256-UtkNsW0mvLfbPSAIIZ1yvX9xzIDtiBeXCjhN2R8JhDc=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     # https://github.com/martanne/dvtm/pull/69
     # Use self-pipe instead of signal blocking fixes issues on darwin.
     (fetchpatch {
       name = "use-self-pipe-fix-darwin";
       url = "https://github.com/martanne/dvtm/commit/1f1ed664d64603f3f1ce1388571227dc723901b2.patch";
-      sha256 = "14j3kks7b1v6qq12442v1da3h7khp02rp0vi0qrz0rfgkg1zilpb";
+      hash = "sha256-69L4w5vPZfAzBnGDmwW4cB44VAtbECICxmaHdfScQ5I=";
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
