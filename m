From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qcdnum: remove
Date: Tue, 23 Dec 2025 18:47:33 +0000
Message-ID: <473642.patch.3e0abb8a026e@nixpkgs.nixlore.dev>
In-Reply-To: <473642@nixpkgs.nixlore.dev>
References: <473642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473642/commits/3e0abb8a026e497bbcf4d7c7347a388c68466a7f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qc/qcdnum/package.nix | 37 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 37 deletions(-)
 delete mode 100644 pkgs/by-name/qc/qcdnum/package.nix

diff --git a/pkgs/by-name/qc/qcdnum/package.nix b/pkgs/by-name/qc/qcdnum/package.nix
deleted file mode 100644
index 2db2f8f837c8..000000000000
--- a/pkgs/by-name/qc/qcdnum/package.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gfortran,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "QCDNUM";
-  version = "18-00-00";
-
-  src = fetchurl {
-    url = "http://www.nikhef.nl/user/h24/qcdnum-files/download/qcdnum${
-      builtins.replaceStrings [ "-" ] [ "" ] version
-    }.tar.gz";
-    hash = "sha256-4Qj5JreEA1LkCAunGRTTQD7YEYNk+HcQ4iH97DIO4gA=";
-  };
-
-  nativeBuildInputs = [ gfortran ];
-  buildInputs = [ zlib ];
-
-  FFLAGS = [
-    "-std=legacy" # fix build with gfortran 10
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "Very fast QCD evolution program written in FORTRAN77";
-    mainProgram = "qcdnum-config";
-    license = lib.licenses.gpl3;
-    homepage = "https://www.nikhef.nl/~h24/qcdnum/index.html";
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ veprbl ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8d4be9208ae9..172e174bb804 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1501,6 +1501,7 @@ mapAliases {
   q2pro = throw "'q2pro' has been removed as upstream repository was deleted and no direct active forks were available."; # Added 2025-12-27
   qcachegrind = throw "'qcachegrind' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
   qes = throw "'qes' has been removed, as it has been merged into shkd"; # Added 2025-12-21
+  qcdnum = throw "'qcdnum' has been removed as it is no longer maintained"; # Added 2025-12-23
   qflipper = throw "'qflipper' has been renamed to/replaced by 'qFlipper'"; # Converted to throw 2025-10-27
   qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
   qrscan = throw "qrscan has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-19
