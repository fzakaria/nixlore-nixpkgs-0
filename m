From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: 26.06 -> 26.09
Date: Fri, 25 Sep 2026 08:47:26 +0000
Message-ID: <566767.patch.1dae665d2407@nixpkgs.nixlore.dev>
In-Reply-To: <566767@nixpkgs.nixlore.dev>
References: <566767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566767/commits/1dae665d240743588ab848543285d98d54e0f988
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/coreboot-toolchain/default.nix |  4 ++--
 .../tools/misc/coreboot-toolchain/stable.nix  | 24 +++++++++----------
 .../tools/misc/coreboot-toolchain/update.sh   |  8 +++++--
 3 files changed, 20 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index 64359f53bd22..59263c1aea1c 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -26,12 +26,12 @@ let
 
       stdenvNoCC.mkDerivation (finalAttrs: {
         pname = "coreboot-toolchain-${arch}";
-        version = "26.06";
+        version = "26.09";
 
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = finalAttrs.version;
-          hash = "sha256-MESai+UGo/Ref5t1VcgCrgQk+2ZeZW4Vh0xk3Z5v8ZE=";
+          hash = "sha256-4NA1T7o/pWobo08B89VyuITaYkMVq5e+bTBys07BnrE=";
           fetchSubmodules = false;
           leaveDotGit = true;
           postFetch = ''
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
index 008cf2d4e1ed..f6e1045a8771 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
@@ -15,10 +15,10 @@
     };
   }
   {
-    name = "mpc-1.3.1.tar.gz";
+    name = "mpc-1.4.1.tar.xz";
     archive = fetchurl {
-      sha256 = "1f2rqz0hdrrhx4y1i5f8pv6yv08a876k1dqcm9s2p26gyn928r5b";
-      url = "mirror://gnu/mpc/mpc-1.3.1.tar.gz";
+      sha256 = "0cg9ff6vzl42d65zfc5bmld526b5rsladm4jr6vx6jqn5z9lq84i";
+      url = "mirror://gnu/mpc/mpc-1.4.1.tar.xz";
     };
   }
   {
@@ -29,10 +29,10 @@
     };
   }
   {
-    name = "binutils-2.45.1.tar.xz";
+    name = "binutils-2.46.1.tar.xz";
     archive = fetchurl {
-      sha256 = "199sa5igipbvz2zg0j1zgvrybphgcznq2bcnjpngs64xzvk03qaz";
-      url = "mirror://gnu/binutils/binutils-2.45.1.tar.xz";
+      sha256 = "1r4l2bmp36ziwa9080gb6z6ji3vnvn1p1jrni7g7ck52rc4sf9z1";
+      url = "mirror://gnu/binutils/binutils-2.46.1.tar.xz";
     };
   }
   {
@@ -43,17 +43,17 @@
     };
   }
   {
-    name = "cmake-4.0.3.tar.gz";
+    name = "cmake-4.3.4.tar.gz";
     archive = fetchurl {
-      sha256 = "1yrzkwkr2nxl8hcjkk333l9ycbw9prkg363k4km609kknyvkfdcd";
-      url = "https://cmake.org/files/v4.0/cmake-4.0.3.tar.gz";
+      sha256 = "1nmd67lrk14pq6bqlrr5yc6l9qdpdvf1wawzadjdfjgbp6bzivzx";
+      url = "https://cmake.org/files/v4.3/cmake-4.3.4.tar.gz";
     };
   }
   {
-    name = "nasm-3.01.tar.bz2";
+    name = "nasm-3.02.tar.bz2";
     archive = fetchurl {
-      sha256 = "1cf08p8ak15sksbzfyjxaiqggkjwc35f9yzjc9w29wzfn3riyyvs";
-      url = "https://www.nasm.us/pub/nasm/releasebuilds/3.01/nasm-3.01.tar.bz2";
+      sha256 = "1brrwa9hpkqniwabwvb9rbaw2yaaqq1nbrylm7j7jlv1h4rdjznf";
+      url = "https://www.nasm.us/pub/nasm/releasebuilds/3.02/nasm-3.02.tar.bz2";
     };
   }
 ]
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
index ca59f795c0b7..a2a06bf4bb75 100755
--- a/pkgs/development/tools/misc/coreboot-toolchain/update.sh
+++ b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
@@ -14,7 +14,11 @@ src="$(nix-build . --no-out-link -A coreboot-toolchain.i386.src)"
 urls=$("${src}/util/crossgcc/buildgcc" -u)
 
 tmp=$(mktemp)
-echo '{ fetchurl }: [' >"$tmp"
+
+cat <<EOF >>"$tmp"
+{ fetchurl }:
+[
+EOF
 
 for url in $urls; do
     name="$(basename "$url")"
@@ -35,4 +39,4 @@ echo ']' >>"$tmp"
 
 sed -i -e 's/https\:\/\/ftpmirror\.gnu\.org/mirror\:\/\/gnu/g' "$tmp"
 
-mv "$tmp" "${pkg_dir}/sources.nix"
+mv -f "$tmp" "${pkg_dir}/stable.nix"
