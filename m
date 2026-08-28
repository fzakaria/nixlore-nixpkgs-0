From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gccNGPackages.libgomp: size the device UID buffer for a negative int
Date: Fri, 28 Aug 2026 05:33:17 +0000
Message-ID: <557254.patch.9287f5433e62@nixpkgs.nixlore.dev>
In-Reply-To: <557254@nixpkgs.nixlore.dev>
References: <557254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557254/commits/9287f5433e62cd1f3af2e48ce22b0abbeedd05f4
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gomp_get_uid_for_device` allows ten digits for the `%d`, but `device_num`
is a plain `int`, whose widest rendering is `-2147483648` -- eleven. With
the eight-character `OMP_DEV_` prefix that is twenty bytes plus the NUL into
a nineteen-byte buffer. GCC 16 started noticing, and `libgomp` builds with
`-Werror`:

    target.c:5956:31: error: 'snprintf' output may be truncated before the
    last format character [-Werror=format-truncation=]

A real off-by-one rather than a false positive, so fix the size instead of
silencing the warning. My first guess was that fortify was to blame, since
the diagnostic named `__builtin___snprintf_chk`; it is not -- turning
hardening off only changes the name in the message.

Co-authored-by: Ben Siraphob <bensiraphob@gmail.com>
Assisted-by: Claude Code (Claude Opus 5)
---
 .../gcc/ng/16/libgomp/uid-buffer-size.patch   | 29 +++++++++++++++++++
 .../gcc/ng/common/libgomp/default.nix         |  4 +++
 .../compilers/gcc/ng/common/patches.nix       |  8 +++++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/ng/16/libgomp/uid-buffer-size.patch

diff --git a/pkgs/development/compilers/gcc/ng/16/libgomp/uid-buffer-size.patch b/pkgs/development/compilers/gcc/ng/16/libgomp/uid-buffer-size.patch
new file mode 100644
index 000000000000..5a81de9fa302
--- /dev/null
+++ b/pkgs/development/compilers/gcc/ng/16/libgomp/uid-buffer-size.patch
@@ -0,0 +1,29 @@
+From: John Ericson <git@JohnEricson.me>
+Subject: [PATCH] libgomp: Size the device UID buffer for a negative int
+
+`gomp_get_uid_for_device` allows ten digits for the `%d`, but `device_num`
+is a plain `int`, whose widest rendering is `-2147483648` -- eleven.  With
+the eight-character prefix that is twenty bytes plus the NUL into a
+nineteen-byte buffer, so `snprintf` truncates.  GCC 16 notices, and
+`libgomp` builds with `-Werror`:
+
+    target.c:5956:31: error: 'snprintf' output may be truncated before the
+    last format character [-Werror=format-truncation=]
+
+Allow the sign.
+
+TODO: send upstream.
+---
+diff --git a/libgomp/target.c b/libgomp/target.c
+index d562b0493..526875504 100644
+--- a/libgomp/target.c
++++ b/libgomp/target.c
+@@ -5950,7 +5950,7 @@ gomp_get_uid_for_device (struct gomp_device_descr *devicep, int device_num)
+     devicep->uid = devicep->get_uid_func (devicep->target_id);
+   if (!devicep->uid)
+     {
+-      size_t ln = strlen (STR_OMP_DEV_PREFIX) + 10 + 1;
++      size_t ln = strlen (STR_OMP_DEV_PREFIX) + 11 + 1;
+       char *uid;
+       uid = gomp_malloc (ln);
+       snprintf (uid, ln, "%s%d", STR_OMP_DEV_PREFIX, device_num);
diff --git a/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix b/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix
index 19b74a3da0d9..c87ec8b3eff4 100644
--- a/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix
+++ b/pkgs/development/compilers/gcc/ng/common/libgomp/default.nix
@@ -58,6 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     cd $sourceRoot
   '';
 
+  patches = lib.optionals (lib.versionAtLeast release_version "16") [
+    (getVersionFile "libgomp/uid-buffer-size.patch")
+  ];
+
   enableParallelBuilding = true;
 
   nativeBuildInputs = [
diff --git a/pkgs/development/compilers/gcc/ng/common/patches.nix b/pkgs/development/compilers/gcc/ng/common/patches.nix
index ff978e602d90..b90111765e45 100644
--- a/pkgs/development/compilers/gcc/ng/common/patches.nix
+++ b/pkgs/development/compilers/gcc/ng/common/patches.nix
@@ -23,6 +23,14 @@
     }
   ];
 
+  # As above: only under `../16`, so name it for `gitRelease` builds too.
+  "libgomp/uid-buffer-size.patch" = [
+    {
+      after = "16";
+      path = ../16;
+    }
+  ];
+
   # In Git: https://github.com/Ericson2314/gcc/tree/regular-dirs-in-libgcc-15
   "libgcc/force-regular-dirs.patch" = [
     {
