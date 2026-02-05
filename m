From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] minimal-bootstrap.gcc*: hack to fix build on i686-linux
Date: Thu, 05 Feb 2026 19:40:05 +0000
Message-ID: <487398.patch.1e177ef5d9e5@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/1e177ef5d9e582ab6664e62ad2a3110d10f837bf
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/gcc/10.nix        |  8 ++++----
 .../linux/minimal-bootstrap/gcc/glibc.nix     |  1 +
 .../linux/minimal-bootstrap/gcc/latest.nix    | 19 +++++++++++++++----
 3 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
index d2369aa843b1..db4515d1520d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/10.nix
@@ -55,8 +55,8 @@ let
     hash = "sha256-/PeN2WVsEOuM+fvV9ZoLawE4YgX+GTSzsoegoYmBRcA=";
   };
 
-  fakeBuildPlatform = (lib.strings.removeSuffix "-gnu" buildPlatform.config) + "-musl";
-  fakeHostPlatform = (lib.strings.removeSuffix "-gnu" hostPlatform.config) + "-musl";
+  fakeBuildPlatform = lib.systems.elaborate "${buildPlatform.parsed.cpu.name}-unknown-linux-musl";
+  fakeHostPlatform = lib.systems.elaborate "${hostPlatform.parsed.cpu.name}-unknown-linux-musl";
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -137,8 +137,8 @@ bash.runCommand "${pname}-${version}"
 
     bash ./configure \
       --prefix=$out \
-      --build=${fakeBuildPlatform} \
-      --host=${fakeHostPlatform} \
+      --build=${fakeBuildPlatform.config} \
+      --host=${fakeHostPlatform.config} \
       --with-native-system-header-dir=/include \
       --with-sysroot=${musl} \
       --enable-initfini-array \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
index 66813ae06de9..6b8bc100951b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
@@ -132,6 +132,7 @@ bash.runCommand "${pname}-${version}"
       --prefix=$out \
       --build=${buildPlatform.config} \
       --host=${hostPlatform.config} \
+      --target=${hostPlatform.config} \
       --with-native-system-header-dir=${glibc}/include \
       --enable-languages=c,c++ \
       --disable-bootstrap \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
index bdc73df91d69..1503102a4118 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
@@ -53,8 +53,18 @@ let
   };
 
   # see: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=95129
-  fakeBuildPlatform = (lib.strings.removeSuffix "-gnu" buildPlatform.config) + "-musl";
-  fakeHostPlatform = (lib.strings.removeSuffix "-gnu" hostPlatform.config) + "-musl";
+  # HACK: Changing the platforms however breaks i686-linux,
+  # so we only do it for aarch64-linux.
+  fakeBuildPlatform =
+    if buildPlatform.system == "aarch64-linux" then
+      lib.systems.elaborate "${buildPlatform.parsed.cpu.name}-unknown-linux-musl"
+    else
+      buildPlatform;
+  fakeHostPlatform =
+    if hostPlatform.system == "aarch64-linux" then
+      lib.systems.elaborate "${hostPlatform.parsed.cpu.name}-unknown-linux-musl"
+    else
+      hostPlatform;
 in
 bash.runCommand "${pname}-${version}"
   {
@@ -133,8 +143,9 @@ bash.runCommand "${pname}-${version}"
 
     bash ./configure \
       --prefix=$out \
-      --build=${fakeBuildPlatform} \
-      --host=${fakeHostPlatform} \
+      --build=${fakeBuildPlatform.config} \
+      --host=${fakeHostPlatform.config} \
+      --target=${fakeHostPlatform.config} \
       --with-native-system-header-dir=/include \
       --with-sysroot=${musl} \
       --enable-languages=c,c++ \
