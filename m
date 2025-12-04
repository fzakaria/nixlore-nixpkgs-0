From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kmscon: 9.0.0-unstable-2025-01-09 -> 9.1.0-unstable-2025-12-04
Date: Thu, 04 Dec 2025 13:44:43 +0000
Message-ID: <467831.patch.2c95fbe3fca0@nixpkgs.nixlore.dev>
In-Reply-To: <467831@nixpkgs.nixlore.dev>
References: <467831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467831/commits/2c95fbe3fca041c3860afbe6b2aac084ced0eec6
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmscon/package.nix   | 20 +++++++++-----------
 pkgs/by-name/km/kmscon/sandbox.patch |  9 ++++-----
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 6a9d1eb43b8d..6b039e390d3e 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -10,7 +10,6 @@
   libGLU,
   libGL,
   pango,
-  pixman,
   pkg-config,
   docbook_xsl,
   libxslt,
@@ -19,17 +18,21 @@
   check,
   buildPackages,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "kmscon";
-  version = "9.0.0-unstable-2025-01-09";
+  version = "9.1.0-unstable-2025-12-04";
 
   src = fetchFromGitHub {
     owner = "Aetf";
     repo = "kmscon";
-    rev = "a81941f4464e6f9cee75bfb8a1db88c253ede33d";
-    sha256 = "sha256-l7Prt7CsYi4VCnp9xktvqqNT+4djSdO2GvP1JdxhNSI=";
+    rev = "04dca3ce1453c186a9020d64fadf8d984d2143bc";
+    sha256 = "sha256-bwmXXSBV+j4mpnAAmZ9SwFqWNY4LKwLYvh2zVJMO0fU=";
   };
 
+  patches = [
+    ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
+  ];
+
   strictDeps = true;
 
   depsBuildBuild = [
@@ -43,7 +46,6 @@ stdenv.mkDerivation {
     libtsm
     libxkbcommon
     pango
-    pixman
     systemdLibs
     libgbm
     check
@@ -63,10 +65,6 @@ stdenv.mkDerivation {
 
   enableParallelBuilding = true;
 
-  patches = [
-    ./sandbox.patch # Generate system units where they should be (nix store) instead of /etc/systemd/system
-  ];
-
   meta = with lib; {
     description = "KMS/DRM based System Console";
     mainProgram = "kmscon";
@@ -75,4 +73,4 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/km/kmscon/sandbox.patch b/pkgs/by-name/km/kmscon/sandbox.patch
index e70d0da80a19..d4a78c82c500 100644
--- a/pkgs/by-name/km/kmscon/sandbox.patch
+++ b/pkgs/by-name/km/kmscon/sandbox.patch
@@ -13,13 +13,12 @@ index 964b44b..4415084 100644
 +++ b/meson.build
 @@ -39,7 +39,7 @@ mandir = get_option('mandir')
  moduledir = get_option('libdir') / meson.project_name()
- 
+
  systemd_deps = dependency('systemd', required: false)
--systemdsystemunitdir = systemd_deps.get_variable('systemdsystemunitdir', default_value: get_option('libdir') / 'systemd/system')
+-systemdsystemunitdir = systemd_deps.get_variable('systemdsystemunitdir', default_value: 'lib/systemd/system')
 +systemdsystemunitdir = get_option('libdir') / 'systemd'
- 
+
  #
  # Required dependencies
--- 
+--
 2.47.2
-
