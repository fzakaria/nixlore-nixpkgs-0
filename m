From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/59] octavePackages.struct: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:16 +0000
Message-ID: <508480.patch.f84370bfaaa8@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/f84370bfaaa8e932556205a1ee97d7670bdb1f3e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/st/struct/package.nix             | 22 +++++++++++++++++++
 .../octave-modules/struct/default.nix         | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/st/struct/package.nix
 delete mode 100644 pkgs/development/octave-modules/struct/default.nix

diff --git a/pkgs/development/octave-modules/by-name/st/struct/package.nix b/pkgs/development/octave-modules/by-name/st/struct/package.nix
new file mode 100644
index 000000000000..6b59fa7e291d
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/st/struct/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "struct";
+  version = "1.0.18";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-/M6n3YTBEE7TurtHoo8F4AEqicKE85qwlAkEUJFSlM4=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/struct/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Additional structure manipulation functions";
+  };
+}
diff --git a/pkgs/development/octave-modules/struct/default.nix b/pkgs/development/octave-modules/struct/default.nix
deleted file mode 100644
index 6b59fa7e291d..000000000000
--- a/pkgs/development/octave-modules/struct/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "struct";
-  version = "1.0.18";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-/M6n3YTBEE7TurtHoo8F4AEqicKE85qwlAkEUJFSlM4=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/struct/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Additional structure manipulation functions";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 28d23e61d8c5..3a9624d55066 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      struct = callPackage ../development/octave-modules/struct { };
-
       symbolic = callPackage ../development/octave-modules/symbolic {
         inherit (octave) python;
       };
