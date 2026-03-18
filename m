From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] mfcl3770cdwlpr: migrate to by-name, use autoPatchelfHook
Date: Wed, 18 Mar 2026 01:21:31 +0000
Message-ID: <500886.patch.3f44d09b1447@nixpkgs.nixlore.dev>
In-Reply-To: <500886@nixpkgs.nixlore.dev>
References: <500886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500886/commits/3f44d09b14476d0e82e987f0a14cf45fe4516edc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 3.1 Pro
---
 pkgs/by-name/mf/mfcl3770cdwlpr/package.nix | 55 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 2 files changed, 55 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mf/mfcl3770cdwlpr/package.nix

diff --git a/pkgs/by-name/mf/mfcl3770cdwlpr/package.nix b/pkgs/by-name/mf/mfcl3770cdwlpr/package.nix
new file mode 100644
index 000000000000..8b64c00b477a
--- /dev/null
+++ b/pkgs/by-name/mf/mfcl3770cdwlpr/package.nix
@@ -0,0 +1,55 @@
+{
+  pkgsi686Linux,
+  fetchurl,
+  lib,
+}:
+
+pkgsi686Linux.stdenv.mkDerivation (finalAttrs: {
+  pname = "mfcl3770cdwdrv";
+  version = "1.0.2-0";
+
+  src = fetchurl {
+    url = "https://download.brother.com/welcome/dlf103935/mfcl3770cdwpdrv-${finalAttrs.version}.i386.deb";
+    sha256 = "09fhbzhpjymhkwxqyxzv24b06ybmajr6872yp7pri39595mhrvay";
+  };
+
+  nativeBuildInputs = [
+    pkgsi686Linux.dpkg
+    pkgsi686Linux.makeWrapper
+    pkgsi686Linux.autoPatchelfHook
+  ];
+
+  unpackPhase = "dpkg-deb -x $src $out";
+
+  installPhase = ''
+    dir="$out/opt/brother/Printers/mfcl3770cdw/"
+
+    substituteInPlace $dir/lpd/filter_mfcl3770cdw \
+      --replace-fail /usr/bin/perl ${pkgsi686Linux.perl}/bin/perl \
+      --replace-fail "BR_PRT_PATH =~" "BR_PRT_PATH = \"$dir\"; #" \
+      --replace-fail "PRINTER =~" "PRINTER = \"mfcl3770cdw\"; #"
+
+    wrapProgram $dir/lpd/filter_mfcl3770cdw \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          pkgsi686Linux.coreutils
+          pkgsi686Linux.ghostscript
+          pkgsi686Linux.gnugrep
+          pkgsi686Linux.gnused
+          pkgsi686Linux.which
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Brother MCL3770CDW driver";
+    homepage = "http://www.brother.com/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = [ lib.maintainers.steveej ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9e3a6bf8fa2d..e9b42ff86818 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11383,8 +11383,6 @@ with pkgs;
 
   mfcl2700dnlpr = pkgsi686Linux.callPackage ../misc/cups/drivers/mfcl2700dnlpr { };
 
-  # This driver is only available as a 32 bit proprietary binary driver
-  mfcl3770cdwlpr = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).driver;
   mfcl3770cdwcupswrapper = (callPackage ../misc/cups/drivers/brother/mfcl3770cdw { }).cupswrapper;
 
   samsung-unified-linux-driver_1_00_37 = callPackage ../misc/cups/drivers/samsung/1.00.37.nix { };
