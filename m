From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vessel: move to by-name
Date: Sun, 01 Nov 2026 09:54:16 +0000
Message-ID: <581695.patch.1da0b5300bbe@nixpkgs.nixlore.dev>
In-Reply-To: <581695@nixpkgs.nixlore.dev>
References: <581695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581695/commits/1da0b5300bbe9ad5f8e80b713141d6240bdc18ac
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move pkgs/games/vessel to pkgs/by-name/ve/vessel. It was built with
pkgsi686Linux.callPackage, so package.nix now takes pkgsi686Linux and
gets stdenv and its dependencies from it, as kzipmix does.

No rebuilds: the derivation is unchanged.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ve/vessel/isatty.c    |   6 ++
 pkgs/by-name/ve/vessel/package.nix | 108 +++++++++++++++++++++++++++++
 pkgs/games/vessel/default.nix      | 103 ---------------------------
 pkgs/games/vessel/isatty.c         |   6 --
 pkgs/top-level/all-packages.nix    |   2 -
 5 files changed, 114 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/by-name/ve/vessel/isatty.c
 create mode 100644 pkgs/by-name/ve/vessel/package.nix
 delete mode 100644 pkgs/games/vessel/default.nix
 delete mode 100644 pkgs/games/vessel/isatty.c

diff --git a/pkgs/by-name/ve/vessel/isatty.c b/pkgs/by-name/ve/vessel/isatty.c
new file mode 100644
index 000000000000..38ee2b6ce2e8
--- /dev/null
+++ b/pkgs/by-name/ve/vessel/isatty.c
@@ -0,0 +1,6 @@
+// We override isatty to help 'automate' installers. 
+
+// Some installers (mojoinstall) have a stdio GUI that refuses to run if you
+// feed it a file on stdin. This should help that. 
+
+int isatty(int fd) { return 1; }
diff --git a/pkgs/by-name/ve/vessel/package.nix b/pkgs/by-name/ve/vessel/package.nix
new file mode 100644
index 000000000000..15d884a53a33
--- /dev/null
+++ b/pkgs/by-name/ve/vessel/package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  pkgsi686Linux,
+}:
+
+let
+  inherit (pkgsi686Linux)
+    stdenv
+    requireFile
+    SDL
+    libpulseaudio
+    alsa-lib
+    runtimeShell
+    ;
+in
+stdenv.mkDerivation rec {
+  pname = "vessel";
+  version = "12082012";
+
+  goBuyItNow = ''
+    We cannot download the full version automatically, as you require a license.
+    Once you bought a license, you need to add your downloaded version to the nix store.
+    You can do this by using "nix-prefetch-url file://$PWD/vessel-${version}-bin" in the
+    directory where you saved it.
+  '';
+
+  src =
+    if (stdenv.hostPlatform.isi686) then
+      requireFile {
+        message = goBuyItNow;
+        name = "vessel-${version}-bin";
+        sha256 = "1vpwcrjiln2mx43h7ib3jnccyr3chk7a5x2bw9kb4lw8ycygvg96";
+      }
+    else
+      throw "unsupported platform ${stdenv.hostPlatform.system} only i686-linux supported for now.";
+
+  ld_preload = ./isatty.c;
+
+  libPath =
+    lib.makeLibraryPath [
+      stdenv.cc.cc
+      stdenv.cc.libc
+    ]
+    + ":"
+    + lib.makeLibraryPath [
+      SDL
+      libpulseaudio
+      alsa-lib
+    ];
+
+  buildCommand = ''
+    mkdir -p $out/libexec/strangeloop/vessel/
+    mkdir -p $out/bin
+
+    # allow scripting of the mojoinstaller
+    gcc -fPIC -shared -o isatty.so $ld_preload
+
+    echo @@@
+    echo @@@ this next step appears to hang for a while
+    echo @@@
+
+    # if we call ld.so $(bin) we don't need to set the ELF interpreter, and save a patchelf step.
+    LD_PRELOAD=./isatty.so $(cat $NIX_CC/nix-support/dynamic-linker) $src << IM_A_BOT
+    n
+    $out/libexec/strangeloop/vessel/
+    IM_A_BOT
+
+    # use nix SDL libraries
+    rm $out/libexec/strangeloop/vessel/x86/libSDL*
+    rm $out/libexec/strangeloop/vessel/x86/libstdc++*
+
+    # props to Ethan Lee (the Vessel porter) for understanding
+    # how $ORIGIN works in rpath. There is hope for humanity.
+    patchelf \
+      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
+      $out/libexec/strangeloop/vessel/x86/vessel.x86
+
+    # we need to libs to find their deps
+    for lib in $out/libexec/strangeloop/vessel/x86/lib* ; do
+    patchelf \
+      --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
+      $lib
+    done
+
+    cat > $out/bin/Vessel << EOW
+    #!${runtimeShell}
+    cd $out/libexec/strangeloop/vessel/
+    exec ./x86/vessel.x86
+    EOW
+
+    chmod +x $out/bin/Vessel
+  '';
+
+  meta = {
+    description = "Fluid physics based puzzle game";
+    longDescription = ''
+      Living liquid machines have overrun this world of unstoppable progress,
+      and it is the role of their inventor, Arkwright, to stop the chaos they are
+      causing. Vessel is a game about a man with the power to bring ordinary matter
+      to life, and all the consequences that ensue.
+    '';
+    homepage = "http://www.strangeloopgames.com";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ jcumming ];
+  };
+
+}
diff --git a/pkgs/games/vessel/default.nix b/pkgs/games/vessel/default.nix
deleted file mode 100644
index 8e49a812500c..000000000000
--- a/pkgs/games/vessel/default.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  requireFile,
-  SDL,
-  libpulseaudio,
-  alsa-lib,
-  runtimeShell,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vessel";
-  version = "12082012";
-
-  goBuyItNow = ''
-    We cannot download the full version automatically, as you require a license.
-    Once you bought a license, you need to add your downloaded version to the nix store.
-    You can do this by using "nix-prefetch-url file://$PWD/vessel-${version}-bin" in the
-    directory where you saved it.
-  '';
-
-  src =
-    if (stdenv.hostPlatform.isi686) then
-      requireFile {
-        message = goBuyItNow;
-        name = "vessel-${version}-bin";
-        sha256 = "1vpwcrjiln2mx43h7ib3jnccyr3chk7a5x2bw9kb4lw8ycygvg96";
-      }
-    else
-      throw "unsupported platform ${stdenv.hostPlatform.system} only i686-linux supported for now.";
-
-  ld_preload = ./isatty.c;
-
-  libPath =
-    lib.makeLibraryPath [
-      stdenv.cc.cc
-      stdenv.cc.libc
-    ]
-    + ":"
-    + lib.makeLibraryPath [
-      SDL
-      libpulseaudio
-      alsa-lib
-    ];
-
-  buildCommand = ''
-    mkdir -p $out/libexec/strangeloop/vessel/
-    mkdir -p $out/bin
-
-    # allow scripting of the mojoinstaller
-    gcc -fPIC -shared -o isatty.so $ld_preload
-
-    echo @@@
-    echo @@@ this next step appears to hang for a while
-    echo @@@
-
-    # if we call ld.so $(bin) we don't need to set the ELF interpreter, and save a patchelf step.
-    LD_PRELOAD=./isatty.so $(cat $NIX_CC/nix-support/dynamic-linker) $src << IM_A_BOT
-    n
-    $out/libexec/strangeloop/vessel/
-    IM_A_BOT
-
-    # use nix SDL libraries
-    rm $out/libexec/strangeloop/vessel/x86/libSDL*
-    rm $out/libexec/strangeloop/vessel/x86/libstdc++*
-
-    # props to Ethan Lee (the Vessel porter) for understanding
-    # how $ORIGIN works in rpath. There is hope for humanity.
-    patchelf \
-      --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-      --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
-      $out/libexec/strangeloop/vessel/x86/vessel.x86
-
-    # we need to libs to find their deps
-    for lib in $out/libexec/strangeloop/vessel/x86/lib* ; do
-    patchelf \
-      --set-rpath $libPath:$out/libexec/strangeloop/vessel/x86/ \
-      $lib
-    done
-
-    cat > $out/bin/Vessel << EOW
-    #!${runtimeShell}
-    cd $out/libexec/strangeloop/vessel/
-    exec ./x86/vessel.x86
-    EOW
-
-    chmod +x $out/bin/Vessel
-  '';
-
-  meta = {
-    description = "Fluid physics based puzzle game";
-    longDescription = ''
-      Living liquid machines have overrun this world of unstoppable progress,
-      and it is the role of their inventor, Arkwright, to stop the chaos they are
-      causing. Vessel is a game about a man with the power to bring ordinary matter
-      to life, and all the consequences that ensue.
-    '';
-    homepage = "http://www.strangeloopgames.com";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ jcumming ];
-  };
-
-}
diff --git a/pkgs/games/vessel/isatty.c b/pkgs/games/vessel/isatty.c
deleted file mode 100644
index 38ee2b6ce2e8..000000000000
--- a/pkgs/games/vessel/isatty.c
+++ /dev/null
@@ -1,6 +0,0 @@
-// We override isatty to help 'automate' installers. 
-
-// Some installers (mojoinstall) have a stdio GUI that refuses to run if you
-// feed it a file on stdin. This should help that. 
-
-int isatty(int fd) { return 1; }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a01f39b8827..b0ffa8e13016 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9488,8 +9488,6 @@ with pkgs;
   # To ensure vdrift's code is built on hydra
   vdrift-bin = vdrift.bin;
 
-  vessel = pkgsi686Linux.callPackage ../games/vessel { };
-
   wesnoth-devel = callPackage ../by-name/we/wesnoth/package.nix { enableDevel = true; };
 
   inherit (callPackage ../games/xonotic { })
