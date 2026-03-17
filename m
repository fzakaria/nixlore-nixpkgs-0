From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vessel: migrate to by-name, use multilib
Date: Tue, 17 Mar 2026 00:01:22 +0000
Message-ID: <500560.patch.d58f43d5d1d9@nixpkgs.nixlore.dev>
In-Reply-To: <500560@nixpkgs.nixlore.dev>
References: <500560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500560/commits/d58f43d5d1d9a53595f9d5004fbd0a468cbef179
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vessel/isatty.c    |   6 ++
 pkgs/by-name/ve/vessel/package.nix |  95 ++++++++++++++++++++++++++
 pkgs/games/vessel/default.nix      | 103 -----------------------------
 pkgs/games/vessel/isatty.c         |   6 --
 pkgs/top-level/all-packages.nix    |   2 -
 5 files changed, 101 insertions(+), 111 deletions(-)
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
index 000000000000..b74d241d493d
--- /dev/null
+++ b/pkgs/by-name/ve/vessel/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  requireFile,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation rec {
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
+  src = requireFile {
+    message = goBuyItNow;
+    name = "vessel-${version}-bin";
+    sha256 = "1vpwcrjiln2mx43h7ib3jnccyr3chk7a5x2bw9kb4lw8ycygvg96";
+  };
+
+  ld_preload = ./isatty.c;
+
+  libPath =
+    lib.makeLibraryPath [
+      pkgsi686Linux.stdenv.cc.cc
+      pkgsi686Linux.stdenv.cc.libc
+    ]
+    + ":"
+    + lib.makeLibraryPath [
+      pkgsi686Linux.SDL
+      pkgsi686Linux.libpulseaudio
+      pkgsi686Linux.alsa-lib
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
+    #!${pkgsi686Linux.runtimeShell}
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
index f864001a47cc..6fba761c38eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11079,8 +11079,6 @@ with pkgs;
   # To ensure vdrift's code is built on hydra
   vdrift-bin = vdrift.bin;
 
-  vessel = pkgsi686Linux.callPackage ../games/vessel { };
-
   wesnoth-devel = callPackage ../by-name/we/wesnoth/package.nix { enableDevel = true; };
 
   inherit (callPackage ../games/xonotic { })
