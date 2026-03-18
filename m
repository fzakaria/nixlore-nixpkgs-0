From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] dcp9020cdwlpr: migrate to by-name
Date: Wed, 18 Mar 2026 01:21:29 +0000
Message-ID: <500886.patch.1e9dfc129502@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/1e9dfc129502239d6d6260e19885196bf049d28b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/dc/dcp9020cdwlpr/package.nix | 62 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 2 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/dc/dcp9020cdwlpr/package.nix

diff --git a/pkgs/by-name/dc/dcp9020cdwlpr/package.nix b/pkgs/by-name/dc/dcp9020cdwlpr/package.nix
new file mode 100644
index 000000000000..102387ab8075
--- /dev/null
+++ b/pkgs/by-name/dc/dcp9020cdwlpr/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchurl,
+  pkgsi686Linux,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "dcp9020cdw-lpr";
+  version = "1.1.2";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf100441/dcp9020cdwlpr-${finalAttrs.version}-1.i386.deb";
+    sha256 = "1z6nma489s0a0b0a8wyg38yxanz4k99dg29fyjs4jlprsvmwk56y";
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
+    substituteInPlace $out/opt/brother/Printers/dcp9020cdw/lpd/filterdcp9020cdw \
+    --replace-fail /opt "$out/opt"
+
+    mkdir -p $out/lib/cups/filter/
+    ln -s $out/opt/brother/Printers/dcp9020cdw/lpd/filterdcp9020cdw $out/lib/cups/filter/brother_lpdwrapper_dcp9020cdw
+
+    wrapProgram $out/opt/brother/Printers/dcp9020cdw/lpd/filterdcp9020cdw \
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
+    description = "Brother dcp9020cdw printer driver";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    downloadPage = "https://support.brother.com/g/b/downloadlist.aspx?c=gb&lang=en&prod=dcp9020cdw_eu&os=128";
+    maintainers = with lib.maintainers; [ pshirshov ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b106db46bd00..751741c3f11c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11111,8 +11111,6 @@ with pkgs;
     withNonfreeDb = true;
   };
 
-  dcp9020cdwlpr = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).driver;
-
   dcp9020cdw-cupswrapper = (callPackage ../misc/cups/drivers/brother/dcp9020cdw { }).cupswrapper;
 
   dcpj785dw = (pkgsi686Linux.callPackage ../misc/cups/drivers/brother/dcpj785dw { }).driver;
