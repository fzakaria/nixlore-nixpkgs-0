From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/24] bmrsa: migrate to by-name
Date: Mon, 27 Apr 2026 13:46:11 +0000
Message-ID: <514031.patch.d0aae9eee2ee@nixpkgs.nixlore.dev>
In-Reply-To: <514031@nixpkgs.nixlore.dev>
References: <514031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514031/commits/d0aae9eee2eed12c4c502c52e191d6a03e8fd371
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bm/bmrsa/package.nix | 35 +++++++++++++++++++++++++++++++
 pkgs/tools/security/bmrsa/11.nix  | 35 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/bm/bmrsa/package.nix
 delete mode 100644 pkgs/tools/security/bmrsa/11.nix

diff --git a/pkgs/by-name/bm/bmrsa/package.nix b/pkgs/by-name/bm/bmrsa/package.nix
new file mode 100644
index 000000000000..19f0b6d0bf32
--- /dev/null
+++ b/pkgs/by-name/bm/bmrsa/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  unzip,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bmrsa";
+  version = "11";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/bmrsa/bmrsa${version}.zip";
+    sha256 = "0ksd9xkvm9lkvj4yl5sl0zmydp1wn3xhc55b28gj70gi4k75kcl4";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  unpackPhase = ''
+    mkdir bmrsa
+    cd bmrsa
+    unzip ${src}
+    sed -e 's/gcc/g++/' -i Makefile
+    mkdir -p $out/bin
+    echo -e 'install:\n\tcp bmrsa '$out'/bin' >> Makefile
+  '';
+
+  meta = {
+    description = "RSA utility";
+    mainProgram = "bmrsa";
+    homepage = "http://bmrsa.sourceforge.net/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/tools/security/bmrsa/11.nix b/pkgs/tools/security/bmrsa/11.nix
deleted file mode 100644
index 19f0b6d0bf32..000000000000
--- a/pkgs/tools/security/bmrsa/11.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  unzip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bmrsa";
-  version = "11";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/bmrsa/bmrsa${version}.zip";
-    sha256 = "0ksd9xkvm9lkvj4yl5sl0zmydp1wn3xhc55b28gj70gi4k75kcl4";
-  };
-
-  nativeBuildInputs = [ unzip ];
-
-  unpackPhase = ''
-    mkdir bmrsa
-    cd bmrsa
-    unzip ${src}
-    sed -e 's/gcc/g++/' -i Makefile
-    mkdir -p $out/bin
-    echo -e 'install:\n\tcp bmrsa '$out'/bin' >> Makefile
-  '';
-
-  meta = {
-    description = "RSA utility";
-    mainProgram = "bmrsa";
-    homepage = "http://bmrsa.sourceforge.net/";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa027bd4f1db..11a889174ee6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1889,8 +1889,6 @@ with pkgs;
 
   binlore = callPackage ../development/tools/analysis/binlore { };
 
-  bmrsa = callPackage ../tools/security/bmrsa/11.nix { };
-
   bzip2 = callPackage ../tools/compression/bzip2 { };
 
   bzip2_1_1 = callPackage ../tools/compression/bzip2/1_1.nix { };
