From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] minimal-bootstrap.gcc10: fix build on aarch64-linux
Date: Thu, 05 Feb 2026 19:39:59 +0000
Message-ID: <487398.patch.f10c1d951dce@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/f10c1d951dce9ac706033a200d7b086206dcf670
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/gcc/10.nix           | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
index 2823fdc10050..d2369aa843b1 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
@@ -54,6 +54,9 @@ let
     url = "https://gcc.gnu.org/pub/gcc/infrastructure/isl-${islVersion}.tar.bz2";
     hash = "sha256-/PeN2WVsEOuM+fvV9ZoLawE4YgX+GTSzsoegoYmBRcA=";
   };
+
+  fakeBuildPlatform = (lib.strings.removeSuffix "-gnu" buildPlatform.config) + "-musl";
+  fakeHostPlatform = (lib.strings.removeSuffix "-gnu" hostPlatform.config) + "-musl";
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -134,15 +137,24 @@ bash.runCommand "${pname}-${version}"
 
     bash ./configure \
       --prefix=$out \
-      --build=${buildPlatform.config} \
-      --host=${hostPlatform.config} \
+      --build=${fakeBuildPlatform} \
+      --host=${fakeHostPlatform} \
       --with-native-system-header-dir=/include \
       --with-sysroot=${musl} \
+      --enable-initfini-array \
       --enable-languages=c,c++ \
+      --disable-analyzer \
       --disable-bootstrap \
+      --disable-decimal-float \
       --disable-dependency-tracking \
+      --disable-gcov \
+      --disable-libitm \
+      --disable-libgomp \
       --disable-libmpx \
+      --disable-libquadmath \
       --disable-libsanitizer \
+      --disable-libssp \
+      --disable-libvtv \
       --disable-lto \
       --disable-multilib \
       --disable-plugin
