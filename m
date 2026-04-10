From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/59] octavePackages.quaternion: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:08 +0000
Message-ID: <508480.patch.bb3fd8595640@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/bb3fd859564029fe0e687d20443af74d4883c72e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/qu/quaternion/package.nix         | 22 +++++++++++++++++++
 .../octave-modules/quaternion/default.nix     | 22 -------------------
 pkgs/top-level/octave-packages.nix            |  2 --
 3 files changed, 22 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/qu/quaternion/package.nix
 delete mode 100644 pkgs/development/octave-modules/quaternion/default.nix

diff --git a/pkgs/development/octave-modules/by-name/qu/quaternion/package.nix b/pkgs/development/octave-modules/by-name/qu/quaternion/package.nix
new file mode 100644
index 000000000000..a947839d8e91
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/qu/quaternion/package.nix
@@ -0,0 +1,22 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchurl,
+}:
+
+buildOctavePackage rec {
+  pname = "quaternion";
+  version = "2.4.2";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
+    sha256 = "sha256-S8tkdDlyaT8E7W0v6kkGs4qTU/G4DG5vLQvA9vjPOgc=";
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/quaternion/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Quaternion package for GNU Octave, includes a quaternion class with overloaded operators";
+  };
+}
diff --git a/pkgs/development/octave-modules/quaternion/default.nix b/pkgs/development/octave-modules/quaternion/default.nix
deleted file mode 100644
index a947839d8e91..000000000000
--- a/pkgs/development/octave-modules/quaternion/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchurl,
-}:
-
-buildOctavePackage rec {
-  pname = "quaternion";
-  version = "2.4.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/octave/${pname}-${version}.tar.gz";
-    sha256 = "sha256-S8tkdDlyaT8E7W0v6kkGs4qTU/G4DG5vLQvA9vjPOgc=";
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/quaternion/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Quaternion package for GNU Octave, includes a quaternion class with overloaded operators";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 10dc27089f4a..bc9e8259b04f 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      quaternion = callPackage ../development/octave-modules/quaternion { };
-
       queueing = callPackage ../development/octave-modules/queueing { };
 
       signal = callPackage ../development/octave-modules/signal { };
