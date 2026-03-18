From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] mfcj6510dwlpr: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:34 +0000
Message-ID: <500886.patch.b8db7d088dfa@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/b8db7d088dfa2564290918d72ec5d9b2b18c78c1
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mf/mfcj6510dwlpr/package.nix     | 114 ++++++++++++++++
 .../cups/drivers/mfcj6510dwlpr/default.nix    | 125 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 114 insertions(+), 127 deletions(-)
 create mode 100644 pkgs/by-name/mf/mfcj6510dwlpr/package.nix
 delete mode 100644 pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix

diff --git a/pkgs/by-name/mf/mfcj6510dwlpr/package.nix b/pkgs/by-name/mf/mfcj6510dwlpr/package.nix
new file mode 100644
index 000000000000..2d52e9d1d577
--- /dev/null
+++ b/pkgs/by-name/mf/mfcj6510dwlpr/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+# Why:
+# The executable "brprintconf_mfcj6510dw" binary is looking for "/opt/brother/Printers/%s/inf/br%sfunc" and "/opt/brother/Printers/%s/inf/br%src".
+# Whereby, %s is printf(3) string substitution for stdin's arg0 (the command's own filename) from the 10th char forwards, as a runtime dependency.
+# e.g. Say the filename is "0123456789ABCDE", the runtime will be looking for /opt/brother/Printers/ABCDE/inf/brABCDEfunc.
+# Presumably, the binary was designed to be deployed under the filename "printconf_mfcj6510dw", whereby it will search for "/opt/brother/Printers/mfcj6510dw/inf/brmfcj6510dwfunc".
+# For NixOS, we want to change the string to the store path of brmfcj6510dwfunc and brmfcj6510dwrc but we're faced with two complications:
+# 1. Too little room to specify the nix store path. We can't even take advantage of %s by renaming the file to the store path hash since the variable is too short and can't contain the whole hash.
+# 2. The binary needs the directory it's running from to be r/w.
+# What:
+# As such, we strip the path and substitution altogether, leaving only "brmfcj6510dwfunc" and "brmfcj6510dwrc", while filling the leftovers with nulls.
+# Fully null terminating the cstrings is necessary to keep the array the same size and preventing overflows.
+# We then use a shell script to link and execute the binary, func and rc files in a temporary directory.
+# How:
+# In the package, we dump the raw binary as a string of search-able hex values using hexdump. We execute the substitution with sed. We then convert the hex values back to binary form using xxd.
+# We also write a shell script that invoked "mktemp -d" to produce a r/w temporary directory and link what we need in the temporary directory.
+# Result:
+# The user can run brprintconf_mfcj6510dw in the shell.
+
+pkgsi686Linux.stdenv.mkDerivation rec {
+  pname = "mfcj6510dwlpr";
+  version = "3.0.0-1";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf006614/mfcj6510dwlpr-${version}.i386.deb";
+    sha256 = "1ccvx393pqavsgzd8igrzlin5jrsf01d3acyvwqd1d0yz5jgqy6d";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.autoPatchelfHook
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.a2ps
+  ];
+
+  dontUnpack = true;
+
+  brprintconf_mfcj6510dw_script = ''
+    #!${pkgsi686Linux.runtimeShell}
+    cd $(mktemp -d)
+    ln -s @out@/usr/bin/brprintconf_mfcj6510dw_patched brprintconf_mfcj6510dw_patched
+    ln -s @out@/opt/brother/Printers/mfcj6510dw/inf/brmfcj6510dwfunc brmfcj6510dwfunc
+    ln -s @out@/opt/brother/Printers/mfcj6510dw/inf/brmfcj6510dwrc brmfcj6510dwrc
+    ./brprintconf_mfcj6510dw_patched "$@"
+  '';
+
+  installPhase = ''
+    dpkg-deb -x $src $out
+    substituteInPlace $out/opt/brother/Printers/mfcj6510dw/lpd/filtermfcj6510dw \
+      --replace-fail /opt "$out/opt"
+    substituteInPlace $out/opt/brother/Printers/mfcj6510dw/lpd/psconvertij2 \
+      --replace-fail "GHOST_SCRIPT=`which gs`" "GHOST_SCRIPT=${pkgsi686Linux.ghostscript}/bin/gs"
+    substituteInPlace $out/opt/brother/Printers/mfcj6510dw/inf/setupPrintcapij \
+      --replace-fail "/opt/brother/Printers" "$out/opt/brother/Printers" \
+      --replace-fail "printcap.local" "printcap"
+
+    # stripping the hardcoded path.
+    ${pkgsi686Linux.util-linux}/bin/hexdump -ve '1/1 "%.2X"' $out/usr/bin/brprintconf_mfcj6510dw | \
+    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F6272257366756E63.62726d66636a36353130647766756e63000000000000000000000000000000000000000000.' | \
+    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F627225737263.62726D66636A3635313064777263000000000000000000000000000000000000000000.' | \
+    ${pkgsi686Linux.xxd}/bin/xxd -r -p > $out/usr/bin/brprintconf_mfcj6510dw_patched
+
+    chmod +x $out/usr/bin/brprintconf_mfcj6510dw_patched
+
+    # executing from current dir. segfaults if it's not r\w.
+    mkdir -p $out/bin
+    echo -n "$brprintconf_mfcj6510dw_script" > $out/bin/brprintconf_mfcj6510dw
+    chmod +x $out/bin/brprintconf_mfcj6510dw
+    substituteInPlace $out/bin/brprintconf_mfcj6510dw --replace-fail @out@ $out
+
+    mkdir -p $out/lib/cups/filter/
+    ln -s $out/opt/brother/Printers/mfcj6510dw/lpd/filtermfcj6510dw $out/lib/cups/filter/brother_lpdwrapper_mfcj6510dw
+
+    wrapProgram $out/opt/brother/Printers/mfcj6510dw/lpd/psconvertij2 \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.gnused
+          pkgsi686Linux.gawk
+        ]
+      }
+
+    wrapProgram $out/opt/brother/Printers/mfcj6510dw/lpd/filtermfcj6510dw \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.gnused
+          pkgsi686Linux.file
+          pkgsi686Linux.ghostscript
+          pkgsi686Linux.a2ps
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Brother MFC-J6510DW LPR driver";
+    downloadPage = "http://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj6510dw_all&os=128";
+    homepage = "http://www.brother.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = with lib.licenses; unfree;
+    maintainers = with lib.maintainers; [ ramkromberg ];
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix
deleted file mode 100644
index 5a42ba4ef296..000000000000
--- a/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkgsi686Linux,
-  dpkg,
-  makeWrapper,
-  coreutils,
-  gnused,
-  gawk,
-  file,
-  cups,
-  util-linux,
-  xxd,
-  runtimeShell,
-  ghostscript,
-  a2ps,
-}:
-
-# Why:
-# The executable "brprintconf_mfcj6510dw" binary is looking for "/opt/brother/Printers/%s/inf/br%sfunc" and "/opt/brother/Printers/%s/inf/br%src".
-# Whereby, %s is printf(3) string substitution for stdin's arg0 (the command's own filename) from the 10th char forwards, as a runtime dependency.
-# e.g. Say the filename is "0123456789ABCDE", the runtime will be looking for /opt/brother/Printers/ABCDE/inf/brABCDEfunc.
-# Presumably, the binary was designed to be deployed under the filename "printconf_mfcj6510dw", whereby it will search for "/opt/brother/Printers/mfcj6510dw/inf/brmfcj6510dwfunc".
-# For NixOS, we want to change the string to the store path of brmfcj6510dwfunc and brmfcj6510dwrc but we're faced with two complications:
-# 1. Too little room to specify the nix store path. We can't even take advantage of %s by renaming the file to the store path hash since the variable is too short and can't contain the whole hash.
-# 2. The binary needs the directory it's running from to be r/w.
-# What:
-# As such, we strip the path and substitution altogether, leaving only "brmfcj6510dwfunc" and "brmfcj6510dwrc", while filling the leftovers with nulls.
-# Fully null terminating the cstrings is necessary to keep the array the same size and preventing overflows.
-# We then use a shell script to link and execute the binary, func and rc files in a temporary directory.
-# How:
-# In the package, we dump the raw binary as a string of search-able hex values using hexdump. We execute the substitution with sed. We then convert the hex values back to binary form using xxd.
-# We also write a shell script that invoked "mktemp -d" to produce a r/w temporary directory and link what we need in the temporary directory.
-# Result:
-# The user can run brprintconf_mfcj6510dw in the shell.
-
-stdenv.mkDerivation rec {
-  pname = "mfcj6510dwlpr";
-  version = "3.0.0-1";
-
-  src = fetchurl {
-    url = "https://download.brother.com/welcome/dlf006614/mfcj6510dwlpr-${version}.i386.deb";
-    sha256 = "1ccvx393pqavsgzd8igrzlin5jrsf01d3acyvwqd1d0yz5jgqy6d";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [
-    cups
-    ghostscript
-    dpkg
-    a2ps
-  ];
-
-  dontUnpack = true;
-
-  brprintconf_mfcj6510dw_script = ''
-    #!${runtimeShell}
-    cd $(mktemp -d)
-    ln -s @out@/usr/bin/brprintconf_mfcj6510dw_patched brprintconf_mfcj6510dw_patched
-    ln -s @out@/opt/brother/Printers/mfcj6510dw/inf/brmfcj6510dwfunc brmfcj6510dwfunc
-    ln -s @out@/opt/brother/Printers/mfcj6510dw/inf/brmfcj6510dwrc brmfcj6510dwrc
-    ./brprintconf_mfcj6510dw_patched "$@"
-  '';
-
-  installPhase = ''
-    dpkg-deb -x $src $out
-    substituteInPlace $out/opt/brother/Printers/mfcj6510dw/lpd/filtermfcj6510dw \
-      --replace /opt "$out/opt"
-    substituteInPlace $out/opt/brother/Printers/mfcj6510dw/lpd/psconvertij2 \
-      --replace "GHOST_SCRIPT=`which gs`" "GHOST_SCRIPT=${ghostscript}/bin/gs"
-    substituteInPlace $out/opt/brother/Printers/mfcj6510dw/inf/setupPrintcapij \
-      --replace "/opt/brother/Printers" "$out/opt/brother/Printers" \
-      --replace "printcap.local" "printcap"
-
-    patchelf --set-interpreter ${pkgsi686Linux.stdenv.cc.libc.out}/lib/ld-linux.so.2 \
-      --set-rpath $out/opt/brother/Printers/mfcj6510dw/inf:$out/opt/brother/Printers/mfcj6510dw/lpd \
-      $out/opt/brother/Printers/mfcj6510dw/lpd/brmfcj6510dwfilter
-    patchelf --set-interpreter ${pkgsi686Linux.stdenv.cc.libc.out}/lib/ld-linux.so.2 $out/usr/bin/brprintconf_mfcj6510dw
-
-    #stripping the hardcoded path.
-    ${util-linux}/bin/hexdump -ve '1/1 "%.2X"' $out/usr/bin/brprintconf_mfcj6510dw | \
-    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F6272257366756E63.62726d66636a36353130647766756e63000000000000000000000000000000000000000000.' | \
-    sed 's.2F6F70742F62726F746865722F5072696E746572732F25732F696E662F627225737263.62726D66636A3635313064777263000000000000000000000000000000000000000000.' | \
-    ${xxd}/bin/xxd -r -p > $out/usr/bin/brprintconf_mfcj6510dw_patched
-    chmod +x $out/usr/bin/brprintconf_mfcj6510dw_patched
-    #executing from current dir. segfaults if it's not r\w.
-    mkdir -p $out/bin
-    echo -n "$brprintconf_mfcj6510dw_script" > $out/bin/brprintconf_mfcj6510dw
-    chmod +x $out/bin/brprintconf_mfcj6510dw
-    substituteInPlace $out/bin/brprintconf_mfcj6510dw --replace @out@ $out
-
-    mkdir -p $out/lib/cups/filter/
-    ln -s $out/opt/brother/Printers/mfcj6510dw/lpd/filtermfcj6510dw $out/lib/cups/filter/brother_lpdwrapper_mfcj6510dw
-
-    wrapProgram $out/opt/brother/Printers/mfcj6510dw/lpd/psconvertij2 \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          coreutils
-          gnused
-          gawk
-        ]
-      }
-    wrapProgram $out/opt/brother/Printers/mfcj6510dw/lpd/filtermfcj6510dw \
-      --prefix PATH ":" ${
-        lib.makeBinPath [
-          coreutils
-          gnused
-          file
-          ghostscript
-          a2ps
-        ]
-      }
-  '';
-
-  meta = {
-    description = "Brother MFC-J6510DW LPR driver";
-    downloadPage = "http://support.brother.com/g/b/downloadlist.aspx?c=us&lang=en&prod=mfcj6510dw_all&os=128";
-    homepage = "http://www.brother.com/";
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = with lib.licenses; unfree;
-    maintainers = with lib.maintainers; [ ramkromberg ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 575f120b718c..75cd2ac8986b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11377,8 +11377,6 @@ with pkgs;
     waylandSupport = true;
   };
 
-  mfcj6510dwlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcj6510dwlpr { };
-
   mfcl2700dnlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcl2700dnlpr { };
 
   samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
