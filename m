From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] udisks: move to pkgs/by-name
Date: Thu, 30 Oct 2025 01:49:37 +0000
Message-ID: <456869.patch.772dc221ae01@nixpkgs.nixlore.dev>
In-Reply-To: <456869@nixpkgs.nixlore.dev>
References: <456869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456869/commits/772dc221ae01f5de99f24d55b3692178937ddf6a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ud/udisks/fix-paths.patch        |  69 +++++++
 pkgs/by-name/ud/udisks/force-path.patch       |  17 ++
 pkgs/by-name/ud/udisks/package.nix            | 168 ++++++++++++++++++
 pkgs/os-specific/linux/udisks/2-default.nix   | 168 ------------------
 pkgs/os-specific/linux/udisks/fix-paths.patch |  69 -------
 .../os-specific/linux/udisks/force-path.patch |  17 --
 pkgs/top-level/all-packages.nix               |   3 +-
 7 files changed, 255 insertions(+), 256 deletions(-)
 create mode 100644 pkgs/by-name/ud/udisks/fix-paths.patch
 create mode 100644 pkgs/by-name/ud/udisks/force-path.patch
 create mode 100644 pkgs/by-name/ud/udisks/package.nix
 delete mode 100644 pkgs/os-specific/linux/udisks/2-default.nix
 delete mode 100644 pkgs/os-specific/linux/udisks/fix-paths.patch
 delete mode 100644 pkgs/os-specific/linux/udisks/force-path.patch

diff --git a/pkgs/by-name/ud/udisks/fix-paths.patch b/pkgs/by-name/ud/udisks/fix-paths.patch
new file mode 100644
index 000000000000..76d44b96d551
--- /dev/null
+++ b/pkgs/by-name/ud/udisks/fix-paths.patch
@@ -0,0 +1,69 @@
+diff --git a/data/80-udisks2.rules b/data/80-udisks2.rules
+index ca802cce..bfd1c29e 100644
+--- a/data/80-udisks2.rules
++++ b/data/80-udisks2.rules
+@@ -17,9 +17,9 @@ ENV{DM_UDEV_DISABLE_OTHER_RULES_FLAG}=="?*", GOTO="udisks_probe_end"
+ #
+ # TODO: file bug against mdadm(8) to have --export-prefix option that can be used with e.g. UDISKS_MD_MEMBER
+ #
+-SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="/bin/sh -c '/sbin/mdadm --examine --export $tempnode | /bin/sed s/^MD_/UDISKS_MD_MEMBER_/g'"
++SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="@sh@ -c '@mdadm@ --examine --export $tempnode | @sed@ s/^MD_/UDISKS_MD_MEMBER_/g'"
+
+-SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="/bin/sh -c '/sbin/mdadm --detail --export $tempnode | /bin/sed s/^MD_/UDISKS_MD_/g'"
++SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="@sh@ -c '@mdadm@ --detail --export $tempnode | @sed@ s/^MD_/UDISKS_MD_/g'"
+
+ LABEL="udisks_probe_end"
+
+diff --git a/src/tests/test.c b/src/tests/test.c
+index 3ddbdf2c..a87f960a 100644
+--- a/src/tests/test.c
++++ b/src/tests/test.c
+@@ -71,7 +71,7 @@ test_spawned_job_successful (void)
+ {
+   UDisksSpawnedJob *job;
+
+-  job = udisks_spawned_job_new ("/bin/true", NULL, getuid (), geteuid (), NULL, NULL);
++  job = udisks_spawned_job_new ("@true@", NULL, getuid (), geteuid (), NULL, NULL);
+   udisks_spawned_job_start (job);
+   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_success), NULL);
+   g_object_unref (job);
+@@ -84,10 +84,10 @@ test_spawned_job_failure (void)
+ {
+   UDisksSpawnedJob *job;
+
+-  job = udisks_spawned_job_new ("/bin/false", NULL, getuid (), geteuid (), NULL, NULL);
++  job = udisks_spawned_job_new ("@false@", NULL, getuid (), geteuid (), NULL, NULL);
+   udisks_spawned_job_start (job);
+   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_failure),
+-                             (gpointer) "Command-line `/bin/false' exited with non-zero exit status 1: ");
++                             (gpointer) "Command-line `@false@' exited with non-zero exit status 1: ");
+   g_object_unref (job);
+ }
+
+@@ -119,7 +119,7 @@ test_spawned_job_cancelled_at_start (void)
+
+   cancellable = g_cancellable_new ();
+   g_cancellable_cancel (cancellable);
+-  job = udisks_spawned_job_new ("/bin/true", NULL, getuid (), geteuid (), NULL, cancellable);
++  job = udisks_spawned_job_new ("@true@", NULL, getuid (), geteuid (), NULL, cancellable);
+   udisks_spawned_job_start (job);
+   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_failure),
+                              (gpointer) "Operation was cancelled (g-io-error-quark, 19)");
+@@ -144,7 +144,7 @@ test_spawned_job_cancelled_midway (void)
+   GCancellable *cancellable;
+
+   cancellable = g_cancellable_new ();
+-  job = udisks_spawned_job_new ("/bin/sleep 0.5", NULL, getuid (), geteuid (), NULL, cancellable);
++  job = udisks_spawned_job_new ("@sleep@ 0.5", NULL, getuid (), geteuid (), NULL, cancellable);
+   udisks_spawned_job_start (job);
+   g_timeout_add (10, on_timeout, cancellable); /* 10 msec */
+   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_failure),
+@@ -197,7 +197,7 @@ test_spawned_job_premature_termination (void)
+ {
+   UDisksSpawnedJob *job;
+
+-  job = udisks_spawned_job_new ("/bin/sleep 1000", NULL, getuid (), geteuid (), NULL, NULL /* GCancellable */);
++  job = udisks_spawned_job_new ("@sleep@ 1000", NULL, getuid (), geteuid (), NULL, NULL /* GCancellable */);
+   udisks_spawned_job_start (job);
+   g_object_unref (job);
+ }
diff --git a/pkgs/by-name/ud/udisks/force-path.patch b/pkgs/by-name/ud/udisks/force-path.patch
new file mode 100644
index 000000000000..741f53544bee
--- /dev/null
+++ b/pkgs/by-name/ud/udisks/force-path.patch
@@ -0,0 +1,17 @@
+diff --git a/src/main.c b/src/main.c
+index b4dbf9e0..3171fa34 100644
+--- a/src/main.c
++++ b/src/main.c
+@@ -144,8 +144,7 @@ main (int    argc,
+       g_setenv("G_MESSAGES_DEBUG", "udisks", FALSE);
+     }
+ 
+-  if (g_getenv ("PATH") == NULL)
+-    g_setenv ("PATH", "/usr/bin:/bin:/usr/sbin:/sbin", TRUE);
++  g_setenv ("PATH", "@path@", TRUE);
+ 
+   udisks_notice ("udisks daemon version %s starting", PACKAGE_VERSION);
+ 
+-- 
+2.33.1
+
diff --git a/pkgs/by-name/ud/udisks/package.nix b/pkgs/by-name/ud/udisks/package.nix
new file mode 100644
index 000000000000..0514dac00904
--- /dev/null
+++ b/pkgs/by-name/ud/udisks/package.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  replaceVars,
+  pkg-config,
+  gnused,
+  autoreconfHook,
+  gtk-doc,
+  acl,
+  systemd,
+  glib,
+  libatasmart,
+  polkit,
+  coreutils,
+  bash,
+  which,
+  expat,
+  libxslt,
+  docbook_xsl,
+  util-linux,
+  mdadm,
+  libgudev,
+  libblockdev,
+  parted,
+  gobject-introspection,
+  docbook_xml_dtd_412,
+  docbook_xml_dtd_43,
+  xfsprogs,
+  f2fs-tools,
+  dosfstools,
+  e2fsprogs,
+  btrfs-progs,
+  exfat,
+  nilfs-utils,
+  ntfs3g,
+  nixosTests,
+  udevCheckHook,
+  libiscsi,
+  libconfig,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "udisks";
+  version = "2.10.2";
+
+  src = fetchFromGitHub {
+    owner = "storaged-project";
+    repo = "udisks";
+    tag = "udisks-${version}";
+    hash = "sha256-W0vZY6tYxAJbqxNF3F6F6J6h6XxLT+Fon+LqR6jwFUQ=";
+  };
+
+  outputs = [
+    "out"
+    "man"
+    "dev"
+  ]
+  ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "devdoc";
+
+  patches = [
+    (replaceVars ./fix-paths.patch {
+      false = "${coreutils}/bin/false";
+      mdadm = "${mdadm}/bin/mdadm";
+      sed = "${gnused}/bin/sed";
+      sh = "${bash}/bin/sh";
+      sleep = "${coreutils}/bin/sleep";
+      true = "${coreutils}/bin/true";
+    })
+    (replaceVars ./force-path.patch {
+      path = lib.makeBinPath [
+        btrfs-progs
+        coreutils
+        dosfstools
+        e2fsprogs
+        exfat
+        f2fs-tools
+        nilfs-utils
+        xfsprogs
+        ntfs3g
+        parted
+        util-linux
+      ];
+    })
+  ];
+
+  strictDeps = true;
+  # pkg-config had to be in both to find gtk-doc and gobject-introspection
+  depsBuildBuild = [ pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    which
+    gobject-introspection
+    pkg-config
+    gtk-doc
+    libxslt
+    docbook_xml_dtd_412
+    docbook_xml_dtd_43
+    docbook_xsl
+    udevCheckHook
+  ];
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
+    substituteInPlace udisks/udisksclient.c \
+      --replace 'defined( __GNUC_PREREQ)' 1 \
+      --replace '__GNUC_PREREQ(4,6)' 1
+  '';
+
+  buildInputs = [
+    expat
+    libgudev
+    libblockdev
+    acl
+    systemd
+    glib
+    libatasmart
+    polkit
+    util-linux
+    libiscsi
+    libconfig
+  ];
+
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
+
+  configureFlags = [
+    (lib.enableFeature (stdenv.buildPlatform == stdenv.hostPlatform) "gtk-doc")
+    "--sysconfdir=/etc"
+    "--localstatedir=/var"
+    "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
+    "--with-udevdir=$(out)/lib/udev"
+    "--with-tmpfilesdir=no"
+    "--enable-all-modules"
+    "--enable-btrfs"
+    "--enable-lvm2"
+    "--enable-smart"
+  ];
+
+  makeFlags = [
+    "INTROSPECTION_GIRDIR=$(dev)/share/gir-1.0"
+    "INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0"
+  ];
+
+  installFlags = [
+    "sysconfdir=${placeholder "out"}/etc"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+  doInstallCheck = true;
+
+  passthru = {
+    inherit libblockdev;
+    tests.vm = nixosTests.udisks2;
+  };
+
+  meta = {
+    description = "Daemon, tools and libraries to access and manipulate disks, storage devices and technologies";
+    homepage = "https://www.freedesktop.org/wiki/Software/udisks/";
+    license = with lib.licenses; [
+      lgpl2Plus
+      gpl2Plus
+    ]; # lgpl2Plus for the library, gpl2Plus for the tools & daemon
+    maintainers = with lib.maintainers; [ johnazoidberg ];
+    teams = [ lib.teams.freedesktop ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
deleted file mode 100644
index 0514dac00904..000000000000
--- a/pkgs/os-specific/linux/udisks/2-default.nix
+++ /dev/null
@@ -1,168 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  replaceVars,
-  pkg-config,
-  gnused,
-  autoreconfHook,
-  gtk-doc,
-  acl,
-  systemd,
-  glib,
-  libatasmart,
-  polkit,
-  coreutils,
-  bash,
-  which,
-  expat,
-  libxslt,
-  docbook_xsl,
-  util-linux,
-  mdadm,
-  libgudev,
-  libblockdev,
-  parted,
-  gobject-introspection,
-  docbook_xml_dtd_412,
-  docbook_xml_dtd_43,
-  xfsprogs,
-  f2fs-tools,
-  dosfstools,
-  e2fsprogs,
-  btrfs-progs,
-  exfat,
-  nilfs-utils,
-  ntfs3g,
-  nixosTests,
-  udevCheckHook,
-  libiscsi,
-  libconfig,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "udisks";
-  version = "2.10.2";
-
-  src = fetchFromGitHub {
-    owner = "storaged-project";
-    repo = "udisks";
-    tag = "udisks-${version}";
-    hash = "sha256-W0vZY6tYxAJbqxNF3F6F6J6h6XxLT+Fon+LqR6jwFUQ=";
-  };
-
-  outputs = [
-    "out"
-    "man"
-    "dev"
-  ]
-  ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "devdoc";
-
-  patches = [
-    (replaceVars ./fix-paths.patch {
-      false = "${coreutils}/bin/false";
-      mdadm = "${mdadm}/bin/mdadm";
-      sed = "${gnused}/bin/sed";
-      sh = "${bash}/bin/sh";
-      sleep = "${coreutils}/bin/sleep";
-      true = "${coreutils}/bin/true";
-    })
-    (replaceVars ./force-path.patch {
-      path = lib.makeBinPath [
-        btrfs-progs
-        coreutils
-        dosfstools
-        e2fsprogs
-        exfat
-        f2fs-tools
-        nilfs-utils
-        xfsprogs
-        ntfs3g
-        parted
-        util-linux
-      ];
-    })
-  ];
-
-  strictDeps = true;
-  # pkg-config had to be in both to find gtk-doc and gobject-introspection
-  depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [
-    autoreconfHook
-    which
-    gobject-introspection
-    pkg-config
-    gtk-doc
-    libxslt
-    docbook_xml_dtd_412
-    docbook_xml_dtd_43
-    docbook_xsl
-    udevCheckHook
-  ];
-
-  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
-    substituteInPlace udisks/udisksclient.c \
-      --replace 'defined( __GNUC_PREREQ)' 1 \
-      --replace '__GNUC_PREREQ(4,6)' 1
-  '';
-
-  buildInputs = [
-    expat
-    libgudev
-    libblockdev
-    acl
-    systemd
-    glib
-    libatasmart
-    polkit
-    util-linux
-    libiscsi
-    libconfig
-  ];
-
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
-
-  configureFlags = [
-    (lib.enableFeature (stdenv.buildPlatform == stdenv.hostPlatform) "gtk-doc")
-    "--sysconfdir=/etc"
-    "--localstatedir=/var"
-    "--with-systemdsystemunitdir=$(out)/etc/systemd/system"
-    "--with-udevdir=$(out)/lib/udev"
-    "--with-tmpfilesdir=no"
-    "--enable-all-modules"
-    "--enable-btrfs"
-    "--enable-lvm2"
-    "--enable-smart"
-  ];
-
-  makeFlags = [
-    "INTROSPECTION_GIRDIR=$(dev)/share/gir-1.0"
-    "INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0"
-  ];
-
-  installFlags = [
-    "sysconfdir=${placeholder "out"}/etc"
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-  doInstallCheck = true;
-
-  passthru = {
-    inherit libblockdev;
-    tests.vm = nixosTests.udisks2;
-  };
-
-  meta = {
-    description = "Daemon, tools and libraries to access and manipulate disks, storage devices and technologies";
-    homepage = "https://www.freedesktop.org/wiki/Software/udisks/";
-    license = with lib.licenses; [
-      lgpl2Plus
-      gpl2Plus
-    ]; # lgpl2Plus for the library, gpl2Plus for the tools & daemon
-    maintainers = with lib.maintainers; [ johnazoidberg ];
-    teams = [ lib.teams.freedesktop ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/os-specific/linux/udisks/fix-paths.patch b/pkgs/os-specific/linux/udisks/fix-paths.patch
deleted file mode 100644
index 76d44b96d551..000000000000
--- a/pkgs/os-specific/linux/udisks/fix-paths.patch
+++ /dev/null
@@ -1,69 +0,0 @@
-diff --git a/data/80-udisks2.rules b/data/80-udisks2.rules
-index ca802cce..bfd1c29e 100644
---- a/data/80-udisks2.rules
-+++ b/data/80-udisks2.rules
-@@ -17,9 +17,9 @@ ENV{DM_UDEV_DISABLE_OTHER_RULES_FLAG}=="?*", GOTO="udisks_probe_end"
- #
- # TODO: file bug against mdadm(8) to have --export-prefix option that can be used with e.g. UDISKS_MD_MEMBER
- #
--SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="/bin/sh -c '/sbin/mdadm --examine --export $tempnode | /bin/sed s/^MD_/UDISKS_MD_MEMBER_/g'"
-+SUBSYSTEM=="block", ENV{ID_FS_USAGE}=="raid", ENV{ID_FS_TYPE}=="linux_raid_member", ENV{UDISKS_MD_MEMBER_LEVEL}=="", IMPORT{program}="@sh@ -c '@mdadm@ --examine --export $tempnode | @sed@ s/^MD_/UDISKS_MD_MEMBER_/g'"
-
--SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="/bin/sh -c '/sbin/mdadm --detail --export $tempnode | /bin/sed s/^MD_/UDISKS_MD_/g'"
-+SUBSYSTEM=="block", KERNEL=="md*", ENV{DEVTYPE}!="partition", IMPORT{program}="@sh@ -c '@mdadm@ --detail --export $tempnode | @sed@ s/^MD_/UDISKS_MD_/g'"
-
- LABEL="udisks_probe_end"
-
-diff --git a/src/tests/test.c b/src/tests/test.c
-index 3ddbdf2c..a87f960a 100644
---- a/src/tests/test.c
-+++ b/src/tests/test.c
-@@ -71,7 +71,7 @@ test_spawned_job_successful (void)
- {
-   UDisksSpawnedJob *job;
-
--  job = udisks_spawned_job_new ("/bin/true", NULL, getuid (), geteuid (), NULL, NULL);
-+  job = udisks_spawned_job_new ("@true@", NULL, getuid (), geteuid (), NULL, NULL);
-   udisks_spawned_job_start (job);
-   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_success), NULL);
-   g_object_unref (job);
-@@ -84,10 +84,10 @@ test_spawned_job_failure (void)
- {
-   UDisksSpawnedJob *job;
-
--  job = udisks_spawned_job_new ("/bin/false", NULL, getuid (), geteuid (), NULL, NULL);
-+  job = udisks_spawned_job_new ("@false@", NULL, getuid (), geteuid (), NULL, NULL);
-   udisks_spawned_job_start (job);
-   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_failure),
--                             (gpointer) "Command-line `/bin/false' exited with non-zero exit status 1: ");
-+                             (gpointer) "Command-line `@false@' exited with non-zero exit status 1: ");
-   g_object_unref (job);
- }
-
-@@ -119,7 +119,7 @@ test_spawned_job_cancelled_at_start (void)
-
-   cancellable = g_cancellable_new ();
-   g_cancellable_cancel (cancellable);
--  job = udisks_spawned_job_new ("/bin/true", NULL, getuid (), geteuid (), NULL, cancellable);
-+  job = udisks_spawned_job_new ("@true@", NULL, getuid (), geteuid (), NULL, cancellable);
-   udisks_spawned_job_start (job);
-   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_failure),
-                              (gpointer) "Operation was cancelled (g-io-error-quark, 19)");
-@@ -144,7 +144,7 @@ test_spawned_job_cancelled_midway (void)
-   GCancellable *cancellable;
-
-   cancellable = g_cancellable_new ();
--  job = udisks_spawned_job_new ("/bin/sleep 0.5", NULL, getuid (), geteuid (), NULL, cancellable);
-+  job = udisks_spawned_job_new ("@sleep@ 0.5", NULL, getuid (), geteuid (), NULL, cancellable);
-   udisks_spawned_job_start (job);
-   g_timeout_add (10, on_timeout, cancellable); /* 10 msec */
-   _g_assert_signal_received (job, "completed", G_CALLBACK (on_completed_expect_failure),
-@@ -197,7 +197,7 @@ test_spawned_job_premature_termination (void)
- {
-   UDisksSpawnedJob *job;
-
--  job = udisks_spawned_job_new ("/bin/sleep 1000", NULL, getuid (), geteuid (), NULL, NULL /* GCancellable */);
-+  job = udisks_spawned_job_new ("@sleep@ 1000", NULL, getuid (), geteuid (), NULL, NULL /* GCancellable */);
-   udisks_spawned_job_start (job);
-   g_object_unref (job);
- }
diff --git a/pkgs/os-specific/linux/udisks/force-path.patch b/pkgs/os-specific/linux/udisks/force-path.patch
deleted file mode 100644
index 741f53544bee..000000000000
--- a/pkgs/os-specific/linux/udisks/force-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/main.c b/src/main.c
-index b4dbf9e0..3171fa34 100644
---- a/src/main.c
-+++ b/src/main.c
-@@ -144,8 +144,7 @@ main (int    argc,
-       g_setenv("G_MESSAGES_DEBUG", "udisks", FALSE);
-     }
- 
--  if (g_getenv ("PATH") == NULL)
--    g_setenv ("PATH", "/usr/bin:/bin:/usr/sbin:/sbin", TRUE);
-+  g_setenv ("PATH", "@path@", TRUE);
- 
-   udisks_notice ("udisks daemon version %s starting", PACKAGE_VERSION);
- 
--- 
-2.33.1
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27a3db1de03a..5c32a5a4f265 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10337,8 +10337,7 @@ with pkgs;
     util-linux = util-linuxMinimal;
   };
 
-  udisks2 = callPackage ../os-specific/linux/udisks/2-default.nix { };
-  udisks = udisks2;
+  udisks2 = udisks;
 
   usbrelay = callPackage ../os-specific/linux/usbrelay { };
   usbrelayd = callPackage ../os-specific/linux/usbrelay/daemon.nix { };
