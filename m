From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/59] octavePackages.general: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:43 +0000
Message-ID: <508480.patch.73db790e3c48@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/73db790e3c48c4807b2d90a563de7da32675c213
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ge/general/package.nix            | 32 +++++++++++++++++++
 .../octave-modules/general/default.nix        | 32 -------------------
 pkgs/top-level/octave-packages.nix            |  4 ---
 3 files changed, 32 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/ge/general/package.nix
 delete mode 100644 pkgs/development/octave-modules/general/default.nix

diff --git a/pkgs/development/octave-modules/by-name/ge/general/package.nix b/pkgs/development/octave-modules/by-name/ge/general/package.nix
new file mode 100644
index 000000000000..8ce80b719369
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/ge/general/package.nix
@@ -0,0 +1,32 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+  pkg-config,
+  nettle,
+}:
+
+buildOctavePackage rec {
+  pname = "general";
+  version = "2.1.4";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-sTd31PWTLmiR8qrBPaF/IrjJuLT/jtAXllnr0ZEkFI8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    nettle
+  ];
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/general/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "General tools for Octave";
+  };
+}
diff --git a/pkgs/development/octave-modules/general/default.nix b/pkgs/development/octave-modules/general/default.nix
deleted file mode 100644
index 8ce80b719369..000000000000
--- a/pkgs/development/octave-modules/general/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-  pkg-config,
-  nettle,
-}:
-
-buildOctavePackage rec {
-  pname = "general";
-  version = "2.1.4";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-sTd31PWTLmiR8qrBPaF/IrjJuLT/jtAXllnr0ZEkFI8=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    nettle
-  ];
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/general/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "General tools for Octave";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 114f42273fe6..297ed5a7a102 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,10 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      general = callPackage ../development/octave-modules/general {
-        nettle = pkgs.nettle;
-      };
-
       generate_html = callPackage ../development/octave-modules/generate_html { };
 
       geometry = callPackage ../development/octave-modules/geometry { };
