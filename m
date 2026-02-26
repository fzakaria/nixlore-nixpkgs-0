From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xmlbird: migrate to by-name
Date: Thu, 26 Feb 2026 02:48:25 +0000
Message-ID: <494220.patch.02beed81bd9a@nixpkgs.nixlore.dev>
In-Reply-To: <494220@nixpkgs.nixlore.dev>
References: <494220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494220/commits/02beed81bd9a40fb1f9a46883abfc9003668d339
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlbird/package.nix  | 46 ++++++++++++++++++++++++++++
 pkgs/tools/misc/birdfont/xmlbird.nix | 46 ----------------------------
 pkgs/top-level/all-packages.nix      |  1 -
 3 files changed, 46 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/xm/xmlbird/package.nix
 delete mode 100644 pkgs/tools/misc/birdfont/xmlbird.nix

diff --git a/pkgs/by-name/xm/xmlbird/package.nix b/pkgs/by-name/xm/xmlbird/package.nix
new file mode 100644
index 000000000000..0e3d3d47a1c0
--- /dev/null
+++ b/pkgs/by-name/xm/xmlbird/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  gccStdenv,
+  fetchurl,
+  python3,
+  pkg-config,
+  vala,
+  glib,
+  gobject-introspection,
+}:
+
+gccStdenv.mkDerivation rec {
+  pname = "xmlbird";
+  version = "1.2.15";
+
+  src = fetchurl {
+    url = "https://birdfont.org/${pname}-releases/lib${pname}-${version}.tar.xz";
+    sha256 = "sha256-8GX4ijF+AxaGGFlSxRPOAoUezRG6592jOrifz/mWTRM=";
+  };
+
+  nativeBuildInputs = [
+    python3
+    pkg-config
+    vala
+    gobject-introspection
+  ];
+
+  buildInputs = [ glib ];
+
+  postPatch = ''
+    substituteInPlace configure \
+      --replace 'platform.dist()[0]' '"nix"'
+    patchShebangs .
+  '';
+
+  buildPhase = "./build.py";
+
+  installPhase = "./install.py";
+
+  meta = {
+    description = "XML parser for Vala and C programs";
+    homepage = "https://birdfont.org/xmlbird.php";
+    license = lib.licenses.lgpl3;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/misc/birdfont/xmlbird.nix b/pkgs/tools/misc/birdfont/xmlbird.nix
deleted file mode 100644
index 83a219bc6487..000000000000
--- a/pkgs/tools/misc/birdfont/xmlbird.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  python3,
-  pkg-config,
-  vala,
-  glib,
-  gobject-introspection,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xmlbird";
-  version = "1.2.15";
-
-  src = fetchurl {
-    url = "https://birdfont.org/${pname}-releases/lib${pname}-${version}.tar.xz";
-    sha256 = "sha256-8GX4ijF+AxaGGFlSxRPOAoUezRG6592jOrifz/mWTRM=";
-  };
-
-  nativeBuildInputs = [
-    python3
-    pkg-config
-    vala
-    gobject-introspection
-  ];
-
-  buildInputs = [ glib ];
-
-  postPatch = ''
-    substituteInPlace configure \
-      --replace 'platform.dist()[0]' '"nix"'
-    patchShebangs .
-  '';
-
-  buildPhase = "./build.py";
-
-  installPhase = "./install.py";
-
-  meta = {
-    description = "XML parser for Vala and C programs";
-    homepage = "https://birdfont.org/xmlbird.php";
-    license = lib.licenses.lgpl3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6e9a2b2fdf62..86a4629e65f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1953,7 +1953,6 @@ with pkgs;
   binlore = callPackage ../development/tools/analysis/binlore { };
 
   birdfont = callPackage ../tools/misc/birdfont { };
-  xmlbird = callPackage ../tools/misc/birdfont/xmlbird.nix { stdenv = gccStdenv; };
 
   bmrsa = callPackage ../tools/security/bmrsa/11.nix { };
 
