From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: build box2d vendor package (#373413)
Date: Fri, 20 Mar 2026 10:07:42 +0000
Message-ID: <501570.patch.559099da2cf5@nixpkgs.nixlore.dev>
In-Reply-To: <501570@nixpkgs.nixlore.dev>
References: <501570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501570/commits/559099da2cf56944d07b58db88c008fbef805e0d
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/box2d-no-network.patch | 21 +++++++++++++++++++++
 pkgs/by-name/od/odin/package.nix            | 18 ++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/od/odin/box2d-no-network.patch

diff --git a/pkgs/by-name/od/odin/box2d-no-network.patch b/pkgs/by-name/od/odin/box2d-no-network.patch
new file mode 100644
index 000000000000..3fc0906a9ad6
--- /dev/null
+++ b/pkgs/by-name/od/odin/box2d-no-network.patch
@@ -0,0 +1,21 @@
+diff --git a/vendor/box2d/build_box2d.sh b/vendor/box2d/build_box2d.sh
+index 8d2a7c0..32edb9e 100755
+--- a/vendor/box2d/build_box2d.sh
++++ b/vendor/box2d/build_box2d.sh
+@@ -2,7 +2,6 @@
+ set -eu
+ 
+-VERSION="3.1.1"
+-RELEASE="https://github.com/erincatto/box2d/archive/refs/tags/v$VERSION.tar.gz"
++VERSION="${BOX2D_VERSION:?}"
+ 
+ cd "$(dirname "$0")"
+ 
+@@ -9,2 +9,6 @@
+-curl -O -L "$RELEASE"
++if [[ -z "${BOX2D_TARBALL:-}" ]]; then
++	printf '%s\n' "BOX2D_TARBALL is required" >&2
++	exit 1
++fi
++cp "$BOX2D_TARBALL" "v$VERSION.tar.gz"
+ tar -xzvf "v$VERSION.tar.gz"
diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index abf868f23623..ae06dea8f89c 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -1,14 +1,26 @@
 {
   lib,
   fetchFromGitHub,
+  fetchurl,
   makeBinaryWrapper,
   which,
+  cmake,
   nix-update-script,
   llvmPackages,
+  enableBox2d ? true,
 }:
 
 let
   inherit (llvmPackages) stdenv;
+  box2dVersion = "3.1.1";
+  box2dTarball =
+    if enableBox2d then
+      fetchurl {
+        url = "https://github.com/erincatto/box2d/archive/refs/tags/v${box2dVersion}.tar.gz";
+        hash = "sha256-+275FLUPQxLX2SGmAOq8EjGLs8VaC4wLkGCPpEiO8uQ=";
+      }
+    else
+      null;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "odin";
@@ -28,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     # available on Nix based systems. Instead, use the "system" Raylib version,
     # which can be provided by a pure Nix expression, for example in a shell.
     ./system-raylib.patch
+    ./box2d-no-network.patch
   ];
 
   postPatch = ''
@@ -52,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     makeBinaryWrapper
     which
+    cmake
   ];
 
   installPhase = ''
@@ -84,6 +98,10 @@ stdenv.mkDerivation (finalAttrs: {
     $out/share/vendor/miniaudio/src/build_miniaudio.sh
     $out/share/vendor/kb_text_shape/src/build_unix.sh
 
+    if [ "${lib.boolToString enableBox2d}" = "true" ]; then
+      BOX2D_TARBALL=${box2dTarball} BOX2D_VERSION=${box2dVersion} $out/share/vendor/box2d/build_box2d.sh
+    fi
+
     runHook postInstall
   '';
 
