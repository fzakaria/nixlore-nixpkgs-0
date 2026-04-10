From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/59] octavePackages.strings: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:15 +0000
Message-ID: <508480.patch.23c2cc058c68@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/23c2cc058c689ec4f05ab31ec7db80016a458176
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/st/strings/package.nix            | 46 +++++++++++++++++++
 .../octave-modules/strings/default.nix        | 46 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/st/strings/package.nix
 delete mode 100644 pkgs/development/octave-modules/strings/default.nix

diff --git a/pkgs/development/octave-modules/by-name/st/strings/package.nix b/pkgs/development/octave-modules/by-name/st/strings/package.nix
new file mode 100644
index 000000000000..29230c4aec81
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/st/strings/package.nix
@@ -0,0 +1,46 @@
+{
+  buildOctavePackage,
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  pcre2,
+}:
+
+buildOctavePackage rec {
+  pname = "strings";
+  version = "1.3.1";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-9l5eYgzw5K85trRAJW9eMYZxvf0RDNxDlD0MtwrSCLc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    pcre2
+  ];
+
+  # The gripes library no longer exists.
+  # https://build.opensuse.org/package/view_file/openSUSE:Backports:SLE-15-SP3/octave-forge-strings/octave-forge-strings.spec
+  # toascii is a deprecated function. Has been fixed in recent commits, but has
+  # not been released yet.
+  # https://sourceforge.net/p/octave/strings/ci/2db1dbb75557eef94605cb4ac682783ab78ac8d8/
+  patchPhase = ''
+    sed -i -s -e 's/gripes.h/errwarn.h/' -e 's/gripe_/err_/g' src/*.cc
+    sed -i s/toascii/double/g inst/*.m
+  '';
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/strings/";
+    license = lib.licenses.gpl3Plus;
+    # Claims to have a freebsd license, but I found none.
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Additional functions for manipulation and analysis of strings";
+    # Some pcre symbols claimed to be missing
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/development/octave-modules/strings/default.nix b/pkgs/development/octave-modules/strings/default.nix
deleted file mode 100644
index 29230c4aec81..000000000000
--- a/pkgs/development/octave-modules/strings/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  buildOctavePackage,
-  stdenv,
-  lib,
-  fetchurl,
-  pkg-config,
-  pcre2,
-}:
-
-buildOctavePackage rec {
-  pname = "strings";
-  version = "1.3.1";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-9l5eYgzw5K85trRAJW9eMYZxvf0RDNxDlD0MtwrSCLc=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ];
-
-  buildInputs = [
-    pcre2
-  ];
-
-  # The gripes library no longer exists.
-  # https://build.opensuse.org/package/view_file/openSUSE:Backports:SLE-15-SP3/octave-forge-strings/octave-forge-strings.spec
-  # toascii is a deprecated function. Has been fixed in recent commits, but has
-  # not been released yet.
-  # https://sourceforge.net/p/octave/strings/ci/2db1dbb75557eef94605cb4ac682783ab78ac8d8/
-  patchPhase = ''
-    sed -i -s -e 's/gripes.h/errwarn.h/' -e 's/gripe_/err_/g' src/*.cc
-    sed -i s/toascii/double/g inst/*.m
-  '';
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/strings/";
-    license = lib.licenses.gpl3Plus;
-    # Claims to have a freebsd license, but I found none.
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Additional functions for manipulation and analysis of strings";
-    # Some pcre symbols claimed to be missing
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index b75aabfe7786..28d23e61d8c5 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      strings = callPackage ../development/octave-modules/strings { };
-
       struct = callPackage ../development/octave-modules/struct { };
 
       symbolic = callPackage ../development/octave-modules/symbolic {
