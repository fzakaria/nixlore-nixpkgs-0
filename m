From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/24] dcp375cwlpr: migrate to by-name, use finalAttrs, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:27 +0000
Message-ID: <500886.patch.78a656301c11@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/78a656301c11cb75ba51f30410116417f03ff3d2
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/dc/dcp375cwlpr/package.nix | 62 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 -
 2 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcp375cwlpr/package.nix

diff --git a/pkgs/by-name/dc/dcp375cwlpr/package.nix b/pkgs/by-name/dc/dcp375cwlpr/package.nix
new file mode 100644
index 000000000000..f64dc8573773
--- /dev/null
+++ b/pkgs/by-name/dc/dcp375cwlpr/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "dcp375cw-lpr";
+  version = "1.1.3";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf005427/dcp375cwlpr-${finalAttrs.version}-1.i386.deb";
+    sha256 = "6daf0144b5802ea8da394ca14db0e6f0200d4049545649283791f899b7f7bd26";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.autoPatchelfHook
+  ];
+
+  buildInputs = [
+    pkgsi686Linux.cups
+    pkgsi686Linux.ghostscript
+    pkgsi686Linux.a2ps
+    pkgsi686Linux.gawk
+  ];
+
+  unpackPhase = "dpkg-deb -x $src $out";
+
+  installPhase = ''
+    substituteInPlace $out/opt/brother/Printers/dcp375cw/lpd/filterdcp375cw \
+      --replace-fail /opt "$out/opt"
+
+    mkdir -p $out/lib/cups/filter/
+    ln -s $out/opt/brother/Printers/dcp375cw/lpd/filterdcp375cw $out/lib/cups/filter/brlpdwrapperdcp375cw
+
+    wrapProgram $out/opt/brother/Printers/dcp375cw/lpd/filterdcp375cw \
+      --prefix PATH ":" ${
+        lib.makeBinPath [
+          pkgsi686Linux.gawk
+          pkgsi686Linux.ghostscript
+          pkgsi686Linux.a2ps
+          pkgsi686Linux.file
+          pkgsi686Linux.gnused
+          pkgsi686Linux.gnugrep
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.which
+        ]
+      }
+  '';
+
+  meta = {
+    homepage = "http://www.brother.com/";
+    description = "Brother dcp375cw printer driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=dcp375cw_all&os=128";
+    maintainers = with lib.maintainers; [ marcovergueira ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c8357525f19..8703704f16f4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11111,8 +11111,6 @@ with pkgs;
     withNonfreeDb = true;
   };
 
-  dcp375cwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp375cw { }).driver;
-
   dcp375cw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp375cw { }).cupswrapper;
 
   dcp9020cdwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).driver;
