From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ninja: support character devices (CUSE) for jobservers
Date: Sat, 28 Nov 2026 15:58:11 +0000
Message-ID: <594615.patch.a74954a231f0@nixpkgs.nixlore.dev>
In-Reply-To: <594615@nixpkgs.nixlore.dev>
References: <594615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594615/commits/a74954a231f037a886d7dbf83eb11fbdb52d4d0e
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jobservers like steve relies on CUSE.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 ...2-jobserver-accept-character-devices.patch | 26 +++++++++++++++++++
 pkgs/by-name/ni/ninja/package.nix             |  5 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/ni/ninja/0002-jobserver-accept-character-devices.patch

diff --git a/pkgs/by-name/ni/ninja/0002-jobserver-accept-character-devices.patch b/pkgs/by-name/ni/ninja/0002-jobserver-accept-character-devices.patch
new file mode 100644
index 000000000000..ef9344a99acf
--- /dev/null
+++ b/pkgs/by-name/ni/ninja/0002-jobserver-accept-character-devices.patch
@@ -0,0 +1,26 @@
+Subject: [PATCH] accept a character device as a jobserver
+
+The jobserver token protocol only needs read(2)/write(2), so a character
+device serving tokens (e.g. a CUSE device such as /dev/steve) is as valid a
+transport as a named pipe.
+
+Backport of upstream 71cb2a4d69 ("Permit jobserver on character device in
+addition to a named pipe"), which landed after v1.13.2.
+---
+--- a/src/jobserver-posix.cc
++++ b/src/jobserver-posix.cc
+@@ -26,11 +26,12 @@
+ 
+ namespace {
+ 
+-// Return true if |fd| is a fifo or pipe descriptor.
++// Return true if |fd| is a fifo or a character device.
+ bool IsFifoDescriptor(int fd) {
+   struct stat info;
+   int ret = ::fstat(fd, &info);
+-  return (ret == 0) && ((info.st_mode & S_IFMT) == S_IFIFO);
++  return (ret == 0) && (((info.st_mode & S_IFMT) == S_IFIFO) ||
++                        ((info.st_mode & S_IFMT) == S_IFCHR));
+ }
+ 
+ // Implementation of Jobserver::Client for Posix systems
diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index 39a2ada4da2a..5170eb772fc4 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./0001-spawn-sh-instead-of-bin-sh.patch
   ]
+  # jobserver support only exist since 1.13.
+  ++ lib.optionals (lib.versionAtLeast finalAttrs.version "1.13") [
+    # TODO: remove once 1.13.3 is out, see 71cb2a4d69.
+    ./0002-jobserver-accept-character-devices.patch
+  ]
   # TODO: remove together with ninja 1.11
   ++ lib.optionals (lib.versionOlder finalAttrs.version "1.12") [
     (fetchpatch {
