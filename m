From: "Joshua Peek" <josh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: compile with systemd support flag
Date: Thu, 04 Sep 2025 18:42:05 +0000
Message-ID: <440226.patch.936c86ea0cf9@nixpkgs.nixlore.dev>
In-Reply-To: <440226@nixpkgs.nixlore.dev>
References: <440226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440226/commits/936c86ea0cf9a5dd82f12147a083e60f281b1165
X-GitHub-Login: josh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/package.nix | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/ceph/package.nix b/pkgs/by-name/ce/ceph/package.nix
index 3003e8893957..e2b1d67d4759 100644
--- a/pkgs/by-name/ce/ceph/package.nix
+++ b/pkgs/by-name/ce/ceph/package.nix
@@ -107,6 +107,7 @@
 
   # Linux Only Dependencies
   linuxHeaders,
+  systemd,
   util-linux,
   libuuid,
   udev,
@@ -117,6 +118,7 @@
   libxfs ? null,
   liburing ? null,
   zfs ? null,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 # We must have one crypto library
@@ -402,6 +404,20 @@ stdenv.mkDerivation {
       url = "https://gitlab.alpinelinux.org/ashpool/aports/-/raw/d22b70eafe33c3daabe4eea6913c5be87d9463ad/community/ceph19/cpp_redis.patch";
       hash = "sha256-wxPIsYt25CjXhJ6kmr/MXwFD58Sl4y4W+r9jAMND+uw=";
     })
+
+    # See:
+    # * <https://github.com/ceph/ceph/pull/55560>
+    # * <https://github.com/ceph/ceph/pull/60575>
+    (fetchpatch2 {
+      name = "ceph-systemd-sans-cluster-name.patch";
+      url = "https://github.com/ceph/ceph/commit/5659920c7c128cb8d9552580dbe23dd167a56c31.patch?full_index=1";
+      hash = "sha256-Uch8ZghyTowUvSq0p/RxiVpdG1Yqlww9inpVksO6zyk=";
+    })
+    (fetchpatch2 {
+      name = "ceph-systemd-prefix.patch";
+      url = "https://github.com/ceph/ceph/commit/9b38df488d7101b02afa834ea518fd52076d582a.patch?full_index=1";
+      hash = "sha256-VcbJhCGTUdNISBd6P96Mm5M3fFVmZ8r7pMl+srQmnIQ=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -519,6 +535,9 @@ stdenv.mkDerivation {
     substituteInPlace src/client/fuse_ll.cc \
       --replace-fail "mount -i -o remount" "${util-linux}/bin/mount -i -o remount"
 
+    substituteInPlace systemd/*.service.in \
+      --replace-quiet "/bin/kill" "${util-linux}/bin/kill"
+
     substituteInPlace src/{ceph-osd-prestart.sh,ceph-post-file.in,init-ceph.in} \
        --replace-fail "GETOPT=/usr/local/bin/getopt" "GETOPT=${getopt}/bin/getopt" \
        --replace-fail "GETOPT=getopt" "GETOPT=${getopt}/bin/getopt"
@@ -532,7 +551,8 @@ stdenv.mkDerivation {
     "-DCMAKE_INSTALL_DATADIR=${placeholder "lib"}/lib"
 
     "-DWITH_CEPHFS_SHELL:BOOL=ON"
-    "-DWITH_SYSTEMD:BOOL=OFF"
+    "-DWITH_SYSTEMD:BOOL=${if withSystemd then "ON" else "OFF"}"
+    "-DSYSTEMD_SYSTEM_UNIT_DIR=${placeholder "out"}/lib/systemd/system"
     # `WITH_JAEGER` requires `thrift` as a depenedncy (fine), but the build fails with:
     #     CMake Error at src/opentelemetry-cpp-stamp/opentelemetry-cpp-build-Release.cmake:49 (message):
     #     Command failed: 2
