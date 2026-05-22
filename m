From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] fped: drop
Date: Fri, 22 May 2026 00:03:25 +0000
Message-ID: <522843.patch.cca51b0cdd91@nixpkgs.nixlore.dev>
In-Reply-To: <522843@nixpkgs.nixlore.dev>
References: <522843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522843/commits/cca51b0cdd911db32f723c5c6823215b7efe3c36
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: codex with gpt-5.5-high
---
 pkgs/by-name/fp/fped/package.nix | 63 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/fp/fped/package.nix

diff --git a/pkgs/by-name/fp/fped/package.nix b/pkgs/by-name/fp/fped/package.nix
deleted file mode 100644
index 0cfb5c180913..000000000000
--- a/pkgs/by-name/fp/fped/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  flex,
-  bison,
-  fig2dev,
-  imagemagick,
-  netpbm,
-  gtk2,
-  pkg-config,
-}:
-
-stdenv.mkDerivation {
-  pname = "fped";
-  version = "unstable-2017-05-11";
-
-  src = fetchgit {
-    url = "git://projects.qi-hardware.com/fped.git";
-    rev = "fa98e58157b6f68396d302c32421e882ac87f45b";
-    sha256 = "0xv364a00zwxhd9kg1z9sch5y0cxnrhk546asspyb9bh58sdzfy7";
-  };
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace-fail 'pkg-config' '${stdenv.cc.targetPrefix}pkg-config'
-  '';
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: postscript.o:postscript.h:29: multiple definition of
-  #     `postscript_params'; fped.o:postscript.h:29: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  # This uses '/bin/bash', '/usr/local' and 'lex' by default
-  makeFlags = [
-    "PREFIX=${placeholder "out"}"
-    "LEX=flex"
-    "RGBDEF=${netpbm.out}/share/netpbm/misc/rgb.txt"
-  ];
-
-  nativeBuildInputs = [
-    flex
-    bison
-    pkg-config
-    imagemagick
-    fig2dev
-    netpbm
-  ];
-
-  buildInputs = [
-    flex
-    gtk2
-  ];
-
-  meta = {
-    description = "Editor that allows the interactive creation of footprints electronic components";
-    mainProgram = "fped";
-    homepage = "http://projects.qi-hardware.com/index.php/p/fped/";
-    license = lib.licenses.gpl2;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c2c07565d362..71405fa29d29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -827,6 +827,7 @@ mapAliases {
   ); # Converted to warning 2025-10-28
   forge = throw "forge was removed due to numerous vulnerabilities in freeimage"; # Added 2025-10-23
   forgejo-actions-runner = throw "'forgejo-actions-runner' has been renamed to/replaced by 'forgejo-runner'"; # Converted to throw 2025-10-27
+  fped = throw "'fped' has been removed, as it is unmaintained upstream and depends on GTK 2. Consider using 'kicad' instead."; # Added 2026-05-22
   fractal-next = throw "'fractal-next' has been renamed to/replaced by 'fractal'"; # Converted to throw 2025-10-27
   framac = frama-c; # Added 2026-04-24
   framework-system-tools = throw "'framework-system-tools' has been renamed to/replaced by 'framework-tool'"; # Converted to throw 2025-10-27
