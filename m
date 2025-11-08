From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] eli: 4.8.1 -> 4.9.4
Date: Sat, 08 Nov 2025 15:52:13 +0000
Message-ID: <459776.c3506661415@nixpkgs.nixlore.dev>
In-Reply-To: <459776@nixpkgs.nixlore.dev>
References: <459776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459776#issuecomment-3506661415
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More cleanup is likely possible, eli does build with the following changes done on top of this PR:

```diff
diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index 8a62d3f16a71..70af3ffc88cc 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -2,52 +2,27 @@
   lib,
   stdenv,
   fetchurl,
-  symlinkJoin,
   makeWrapper,
-  tcl,
   fontconfig,
   tk,
   ncurses,
-  xorg,
   file,
 }:
 
-let
-  # eli derives the location of the include folder from the location of the lib folder
-  tk_combined = symlinkJoin {
-    name = "tk_combined";
-    paths = [
-      tk
-      tk.dev
-    ];
-  };
-  curses_combined = symlinkJoin {
-    name = "curses_combined";
-    paths = [
-      ncurses
-      ncurses.dev
-    ];
-  };
-in
 stdenv.mkDerivation rec {
   pname = "eli";
   version = "4.9.4";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/eli-project/Eli/Eli%20${version}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-evEdDSc0QxntMHwgC6e53PLC4O1ZZTvUN3y9i8DB+8I=";
+    hash = "sha256-evEdDSc0QxntMHwgC6e53PLC4O1ZZTvUN3y9i8DB+8I=";
   };
 
   buildInputs = [
     ncurses
+    tk
     fontconfig
-  ]
-  ++ (with xorg; [
-    libX11.dev
-    libXt.dev
-    libXaw.dev
-    libXext.dev
-  ]);
+  ];
 
   nativeBuildInputs = [
     file
@@ -57,17 +32,7 @@ stdenv.mkDerivation rec {
   # skip interactive browser check
   buildFlags = [ "nobrowsers" ];
 
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: cexp.o:(.bss+0x40): multiple definition of `obstck'; cccp.o:(.bss+0x0): first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  preConfigure = ''
-    configureFlagsArray=(
-      --with-tcltk="${tcl} ${tk_combined}"
-      --with-curses="${curses_combined}"
-    )
-    export ODIN_LOCALIPC=1
-  '';
+  env.ODIN_LOCALIPC="1";
 
   postInstall = ''
     wrapProgram "$out/bin/eli" \
```

That said: I don't really care enough, nor do i know how to properly test it...
