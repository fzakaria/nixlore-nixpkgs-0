From: "jane400" <jane400@j4ne.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fakeroot: hide selinux xattrs
Date: Fri, 30 Oct 2026 12:01:35 +0000
Message-ID: <580953.patch.e4659a965e83@nixpkgs.nixlore.dev>
In-Reply-To: <580953@nixpkgs.nixlore.dev>
References: <580953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580953/commits/e4659a965e8319b180863dfab5e26ff32afa9e97
X-GitHub-Login: jane400
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a Linux distro with SELinux enabled (like Fedora) and trying
to build a NixOS sdimage fails otherwise. mkfs.ext4 limits some
attributes for tar ingest already[1], but if I understand correctly
nixpkgs and SElinux isn't a supported combination anyway, so I see
no harm in patching fakeroot here.

> Copying files into the device: set_inode_xattr: No data available while reading attribute "security.selinux" of "./rootImage"
> populate_fs3: No data available while copying xattrs on root directory
> mkfs.ext4: No data available while populating file system

[1]: https://github.com/tytso/e2fsprogs/blob/8fd79523d051d5ea881237f27eb1c664486e0078/misc/create_inode_libarchive.c#L473
---
 .../fa/fakeroot/ignore_selinux_attr.patch        | 16 ++++++++++++++++
 pkgs/by-name/fa/fakeroot/package.nix             |  5 ++++-
 2 files changed, 20 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/fa/fakeroot/ignore_selinux_attr.patch

diff --git a/pkgs/by-name/fa/fakeroot/ignore_selinux_attr.patch b/pkgs/by-name/fa/fakeroot/ignore_selinux_attr.patch
new file mode 100644
index 000000000000..6c6655e10d67
--- /dev/null
+++ b/pkgs/by-name/fa/fakeroot/ignore_selinux_attr.patch
@@ -0,0 +1,16 @@
+diff --git a/libfakeroot.c b/libfakeroot.c
+index d99c385..6e9c87e 100644
+--- a/libfakeroot.c
++++ b/libfakeroot.c
+@@ -1773,8 +1773,10 @@ static int user_xattr_p(char const *name)
+ {
+   static char const USER_DOT[] = "user.";
+   static char const GNU_DOT[] = "gnu.";
++  static char const SELINUX_[] = "security.selinux";
+   return strncmp (name, USER_DOT, sizeof (USER_DOT) - 1) == 0
+-    || strncmp (name, GNU_DOT, sizeof (GNU_DOT) - 1) == 0;
++    || strncmp (name, GNU_DOT, sizeof (GNU_DOT) - 1) == 0
++    || strncmp (name, SELINUX_, sizeof (SELINUX_) - 1) == 0;
+ }
+ 
+ #if defined(HAVE_SETXATTR) || defined(HAVE_LSETXATTR) || defined(HAVE_FSETXATTR)
diff --git a/pkgs/by-name/fa/fakeroot/package.nix b/pkgs/by-name/fa/fakeroot/package.nix
index 5886c86f8ef7..132da59096d1 100644
--- a/pkgs/by-name/fa/fakeroot/package.nix
+++ b/pkgs/by-name/fa/fakeroot/package.nix
@@ -29,7 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1Xmb8OPZSVP4xtSBGuwwKwdVQXixEugMgQfvAJueJAg=";
   };
 
-  patches = lib.optionals stdenv.hostPlatform.isLinux [ ./einval.patch ];
+  patches = lib.optionals stdenv.hostPlatform.isLinux [
+    ./einval.patch
+    ./ignore_selinux_attr.patch
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
