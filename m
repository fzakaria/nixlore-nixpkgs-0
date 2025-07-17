From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] automake118x: init at 1.18.1
Date: Thu, 17 Jul 2025 06:14:50 +0000
Message-ID: <426010.patch.b9dcc6da8179@nixpkgs.nixlore.dev>
In-Reply-To: <426010@nixpkgs.nixlore.dev>
References: <426010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426010/commits/b9dcc6da81797a8acd01e9b9cf1e4717eebd059d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://lists.gnu.org/archive/html/automake/2025-06/msg00029.html
- https://lists.gnu.org/archive/html/automake/2025-05/msg00012.html
---
 .../tools/misc/automake/automake-1.18.x.nix   | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/tools/misc/automake/automake-1.18.x.nix

diff --git a/pkgs/development/tools/misc/automake/automake-1.18.x.nix b/pkgs/development/tools/misc/automake/automake-1.18.x.nix
new file mode 100644
index 000000000000..b149a15846bb
--- /dev/null
+++ b/pkgs/development/tools/misc/automake/automake-1.18.x.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  perl,
+  autoconf,
+  updateAutotoolsGnuConfigScriptsHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "automake";
+  version = "1.18.1";
+
+  src = fetchurl {
+    url = "mirror://gnu/automake/automake-${version}.tar.xz";
+    hash = "sha256-FoqjYyeDUbia9WaERI9SWlvOUHnQtoQr2RD90/FkaIc=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    updateAutotoolsGnuConfigScriptsHook
+    autoconf
+    perl
+  ];
+  buildInputs = [ autoconf ];
+
+  setupHook = ./setup-hook.sh;
+
+  doCheck = false; # takes _a lot_ of time, fails 3 out of 2698 tests, all seem to be related to paths
+  doInstallCheck = false; # runs the same thing, fails the same tests
+
+  # The test suite can run in parallel.
+  enableParallelBuilding = true;
+
+  # Don't fixup "#! /bin/sh" in Libtool, otherwise it will use the
+  # "fixed" path in generated files!
+  dontPatchShebangs = true;
+
+  meta = with lib; {
+    branch = "1.18";
+    homepage = "https://www.gnu.org/software/automake/";
+    description = "GNU standard-compliant makefile generator";
+    license = licenses.gpl2Plus;
+    longDescription = ''
+      GNU Automake is a tool for automatically generating
+      `Makefile.in' files compliant with the GNU Coding
+      Standards.  Automake requires the use of Autoconf.
+    '';
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eeae5c1dece..bd836269c1ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6868,6 +6868,8 @@ with pkgs;
 
   automake117x = callPackage ../development/tools/misc/automake/automake-1.17.x.nix { };
 
+  automake118x = callPackage ../development/tools/misc/automake/automake-1.18.x.nix { };
+
   bandit = with python3Packages; toPythonApplication bandit;
 
   bazel = bazel_6;
