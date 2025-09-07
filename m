From: =?utf-8?q?Filip_Kokosi=C5=84ski?= <filip.kokosinski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tibia: remove
Date: Sun, 07 Sep 2025 15:31:18 +0000
Message-ID: <440972.patch.2df9acc5b797@nixpkgs.nixlore.dev>
In-Reply-To: <440972@nixpkgs.nixlore.dev>
References: <440972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440972/commits/2df9acc5b797a03edf8033ed1167fe0778be233e
X-GitHub-Login: fkokosinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since version 11, Tibia has been shipped with an auto-updating launcher, rendering the current package obsolete.
---
 pkgs/games/tibia/default.nix    | 73 ---------------------------------
 pkgs/top-level/all-packages.nix |  2 -
 2 files changed, 75 deletions(-)
 delete mode 100644 pkgs/games/tibia/default.nix

diff --git a/pkgs/games/tibia/default.nix b/pkgs/games/tibia/default.nix
deleted file mode 100644
index 4855f9339003..000000000000
--- a/pkgs/games/tibia/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  glibc,
-  libX11,
-  runtimeShell,
-  libGLU,
-  libGL,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tibia";
-  version = "10.90";
-
-  src = fetchurl {
-    url = "http://static.tibia.com/download/tibia${lib.replaceStrings [ "." ] [ "" ] version}.tgz";
-    sha256 = "11mkh2dynmbpay51yfaxm5dmcys3rnpk579s9ypfkhblsrchbkhx";
-  };
-
-  shell = stdenv.shell;
-
-  # These binaries come stripped already and trying to strip after the
-  # files are in $out/res and after patchelf just breaks them.
-  # Strangely it works if the files are in $out but then nix doesn't
-  # put them in our PATH. We set all the files to $out/res because
-  # we'll be using a wrapper to start the program which will go into
-  # $out/bin.
-  dontStrip = true;
-
-  installPhase = ''
-    mkdir -pv $out/res
-    cp -r * $out/res
-
-    patchelf --set-interpreter ${glibc.out}/lib/ld-linux.so.2 \
-             --set-rpath ${
-               lib.makeLibraryPath [
-                 stdenv.cc.cc
-                 libX11
-                 libGLU
-                 libGL
-               ]
-             } \
-             "$out/res/Tibia"
-
-    # We've patchelf'd the files. The main ‘Tibia’ binary is a bit
-    # dumb so it looks for ‘./Tibia.dat’. This requires us to be in
-    # the same directory as the file itself but that's very tedious,
-    # especially with nix which changes store hashes. Here we generate
-    # a simple wrapper that we put in $out/bin which will do the
-    # directory changing for us.
-
-    mkdir -pv $out/bin
-
-    # The wrapper script itself. We use $LD_LIBRARY_PATH for libGL.
-    cat << EOF > "$out/bin/Tibia"
-    #!${runtimeShell}
-    cd $out/res
-    ${glibc.out}/lib/ld-linux.so.2 --library-path \$LD_LIBRARY_PATH ./Tibia "\$@"
-    EOF
-
-    chmod +x $out/bin/Tibia
-
-  '';
-
-  meta = {
-    description = "Top-down MMORPG set in a fantasy world";
-    homepage = "http://tibia.com";
-    license = lib.licenses.unfree;
-    platforms = [ "i686-linux" ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17915b05cfcd..e58c57a7cf9d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14181,8 +14181,6 @@ with pkgs;
     ];
   };
 
-  tibia = pkgsi686Linux.callPackage ../games/tibia { };
-
   speed_dreams = callPackage ../games/speed-dreams {
     # Torcs wants to make shared libraries linked with plib libraries (it provides static).
     # i686 is the only platform I know than can do that linking without plib built with -fPIC
