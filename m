From: =?utf-8?q?Thomas_M=C3=BChlbacher?= <tmuehlbacher@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fwupd: shape up patches
Date: Wed, 05 Nov 2025 20:18:42 +0000
Message-ID: <458926.patch.92646c16f918@nixpkgs.nixlore.dev>
In-Reply-To: <458926@nixpkgs.nixlore.dev>
References: <458926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458926/commits/92646c16f918b12d40ebf6c1576073d76655cf47
X-GitHub-Login: tmuehlbacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier for others to apply the patches as commits using
just `git am` to rebase the patches for a new release.

These patch files were generated using the following format-patch
arguments `git format-patch --no-cover-letter --no-signature
--no-numbered --zero-commit -o .../nixpkgs/pkgs/by-name/fw/fwupd -M
origin/main`.
---
 .../0001-Install-fwupdplugin-to-out.patch     |  22 ++
 .../0002-Add-output-for-installed-tests.patch |  76 ++++++
 ...d-option-for-installation-sysconfdir.patch | 232 ++++++++++++++++++
 .../0004-Get-the-efi-app-from-fwupd-efi.patch |  22 ++
 ...d-option-for-installation-sysconfdir.patch | 222 -----------------
 pkgs/by-name/fw/fwupd/efi-app-path.patch      |  19 --
 .../fw/fwupd/install-fwupdplugin-to-out.patch |  19 --
 .../fw/fwupd/installed-tests-path.patch       |  70 ------
 pkgs/by-name/fw/fwupd/package.nix             |   8 +-
 9 files changed, 356 insertions(+), 334 deletions(-)
 create mode 100644 pkgs/by-name/fw/fwupd/0001-Install-fwupdplugin-to-out.patch
 create mode 100644 pkgs/by-name/fw/fwupd/0002-Add-output-for-installed-tests.patch
 create mode 100644 pkgs/by-name/fw/fwupd/0003-Add-option-for-installation-sysconfdir.patch
 create mode 100644 pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch
 delete mode 100644 pkgs/by-name/fw/fwupd/add-option-for-installation-sysconfdir.patch
 delete mode 100644 pkgs/by-name/fw/fwupd/efi-app-path.patch
 delete mode 100644 pkgs/by-name/fw/fwupd/install-fwupdplugin-to-out.patch
 delete mode 100644 pkgs/by-name/fw/fwupd/installed-tests-path.patch

diff --git a/pkgs/by-name/fw/fwupd/0001-Install-fwupdplugin-to-out.patch b/pkgs/by-name/fw/fwupd/0001-Install-fwupdplugin-to-out.patch
new file mode 100644
index 000000000000..326e5b0075d5
--- /dev/null
+++ b/pkgs/by-name/fw/fwupd/0001-Install-fwupdplugin-to-out.patch
@@ -0,0 +1,22 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: r-vdp <ramses@well-founded.dev>
+Date: Mon, 28 Oct 2024 12:07:51 +0100
+Subject: [PATCH] Install fwupdplugin to out
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 3a163331e..cb66be0cc 100644
+--- a/meson.build
++++ b/meson.build
+@@ -733,7 +733,7 @@ if build_standalone
+   if host_machine.system() == 'windows'
+     libdir_pkg = bindir
+   else
+-    libdir_pkg = join_paths(libdir, 'fwupd-@0@'.format(fwupd_version))
++    libdir_pkg = join_paths(prefix, 'lib', 'fwupd-@0@'.format(fwupd_version))
+   endif
+   conf.set_quoted('FWUPD_LIBDIR_PKG', libdir_pkg)
+ endif
diff --git a/pkgs/by-name/fw/fwupd/0002-Add-output-for-installed-tests.patch b/pkgs/by-name/fw/fwupd/0002-Add-output-for-installed-tests.patch
new file mode 100644
index 000000000000..33f33adff193
--- /dev/null
+++ b/pkgs/by-name/fw/fwupd/0002-Add-output-for-installed-tests.patch
@@ -0,0 +1,76 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: r-vdp <ramses@well-founded.dev>
+Date: Tue, 15 Oct 2024 14:49:53 +0200
+Subject: [PATCH] Add output for installed tests
+
+---
+ data/tests/meson.build             | 2 +-
+ meson.build                        | 5 +++--
+ meson_options.txt                  | 4 ++++
+ src/tests/host-emulate/meson.build | 2 +-
+ 4 files changed, 9 insertions(+), 4 deletions(-)
+
+diff --git a/data/tests/meson.build b/data/tests/meson.build
+index 3eba65eea..cf3931bb7 100644
+--- a/data/tests/meson.build
++++ b/data/tests/meson.build
+@@ -122,7 +122,7 @@ configure_file(
+   configuration: con2,
+   install: true,
+   install_tag: 'tests',
+-  install_dir: join_paths(datadir, 'fwupd', 'remotes.d'),
++  install_dir: join_paths(get_option('installed_test_prefix'), 'etc', 'fwupd', 'remotes.d'),
+ )
+ 
+ if umockdev_integration_tests.allowed()
+diff --git a/meson.build b/meson.build
+index cb66be0cc..ca431980b 100644
+--- a/meson.build
++++ b/meson.build
+@@ -239,8 +239,8 @@ else
+   datadir = join_paths(prefix, get_option('datadir'))
+   sysconfdir = join_paths(prefix, get_option('sysconfdir'))
+   localstatedir = join_paths(prefix, get_option('localstatedir'))
+-  installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
+-  installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
++  installed_test_bindir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
++  installed_test_datadir = join_paths(get_option('installed_test_prefix'), 'share', 'installed-tests', meson.project_name())
+   daemon_dir = join_paths(libexecdir, 'fwupd')
+ endif
+ mandir = join_paths(prefix, get_option('mandir'))
+@@ -721,6 +721,7 @@ gnome = import('gnome')
+ i18n = import('i18n')
+ 
+ conf.set_quoted('FWUPD_PREFIX', prefix)
++conf.set_quoted('FWUPD_INSTALLED_TEST_PREFIX', get_option('installed_test_prefix'))
+ conf.set_quoted('FWUPD_BINDIR', bindir)
+ conf.set_quoted('FWUPD_LIBDIR', libdir)
+ conf.set_quoted('FWUPD_LIBEXECDIR', libexecdir)
+diff --git a/meson_options.txt b/meson_options.txt
+index 40103c03e..63c8d288d 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -174,6 +174,10 @@ option('systemd_unit_user',
+   value: 'fwupd-refresh',
+   description: 'User account to use for fwupd-refresh.service (empty for DynamicUser)',
+ )
++option('installed_test_prefix',
++  type: 'string',
++  description: 'Prefix for installed tests'
++)
+ option('tests',
+   type: 'boolean',
+   value: true,
+diff --git a/src/tests/host-emulate/meson.build b/src/tests/host-emulate/meson.build
+index c36da65cd..f0b70d4d6 100644
+--- a/src/tests/host-emulate/meson.build
++++ b/src/tests/host-emulate/meson.build
+@@ -9,7 +9,7 @@ if build_standalone
+       command: [gzip, '-k', '--stdout', '@INPUT@'],
+       install: true,
+       install_tag: 'tests',
+-      install_dir: join_paths(datadir, 'fwupd', 'host-emulate.d'),
++      install_dir: join_paths(get_option('installed_test_prefix'), 'etc', 'fwupd', 'host-emulate.d'),
+     )
+   endforeach
+ endif
diff --git a/pkgs/by-name/fw/fwupd/0003-Add-option-for-installation-sysconfdir.patch b/pkgs/by-name/fw/fwupd/0003-Add-option-for-installation-sysconfdir.patch
new file mode 100644
index 000000000000..b920a93799b1
--- /dev/null
+++ b/pkgs/by-name/fw/fwupd/0003-Add-option-for-installation-sysconfdir.patch
@@ -0,0 +1,232 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: r-vdp <ramses@well-founded.dev>
+Date: Tue, 15 Oct 2024 11:46:38 +0200
+Subject: [PATCH] Add option for installation sysconfdir
+
+---
+ data/bios-settings.d/meson.build |  2 +-
+ data/meson.build                 |  2 +-
+ data/pki/meson.build             |  8 ++++----
+ data/remotes.d/meson.build       |  8 ++++----
+ docs/meson.build                 | 16 ++++++++--------
+ meson.build                      |  6 ++++++
+ meson_options.txt                |  5 +++++
+ plugins/uefi-capsule/meson.build |  4 ++--
+ 8 files changed, 31 insertions(+), 20 deletions(-)
+
+diff --git a/data/bios-settings.d/meson.build b/data/bios-settings.d/meson.build
+index 2a2a07016..99df55afb 100644
+--- a/data/bios-settings.d/meson.build
++++ b/data/bios-settings.d/meson.build
+@@ -2,6 +2,6 @@ if build_standalone and host_machine.system() == 'linux'
+   install_data(
+     'README.md',
+     install_tag: 'doc',
+-    install_dir: join_paths(sysconfdir, 'fwupd', 'bios-settings.d'),
++    install_dir: join_paths(datadir, 'fwupd', 'bios-settings.d'),
+   )
+ endif
+diff --git a/data/meson.build b/data/meson.build
+index 5716669f0..78e754f40 100644
+--- a/data/meson.build
++++ b/data/meson.build
+@@ -29,7 +29,7 @@ if build_standalone
+   install_data(
+     ['fwupd.conf'],
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'fwupd'),
++    install_dir: join_paths(sysconfdir_install, 'fwupd'),
+     install_mode: 'rw-r-----',
+   )
+   plugin_quirks += files('cfi.quirk', 'ds20.quirk', 'power.quirk', 'vendors.quirk')
+diff --git a/data/pki/meson.build b/data/pki/meson.build
+index 5b962adf1..b6575f7e4 100644
+--- a/data/pki/meson.build
++++ b/data/pki/meson.build
+@@ -12,12 +12,12 @@ if supported_gpg
+   install_data(
+     ['GPG-KEY-Linux-Foundation-Firmware', 'GPG-KEY-Linux-Vendor-Firmware-Service'],
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'pki', 'fwupd'),
++    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd'),
+   )
+   install_data(
+     ['GPG-KEY-Linux-Foundation-Metadata', 'GPG-KEY-Linux-Vendor-Firmware-Service'],
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata'),
++    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata'),
+   )
+ endif
+ 
+@@ -25,11 +25,11 @@ if supported_pkcs7
+   install_data(
+     ['LVFS-CA.pem'],
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'pki', 'fwupd'),
++    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd'),
+   )
+   install_data(
+     ['LVFS-CA.pem'],
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata'),
++    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata'),
+   )
+ endif
+diff --git a/data/remotes.d/meson.build b/data/remotes.d/meson.build
+index b8d24c267..0dd4ad32a 100644
+--- a/data/remotes.d/meson.build
++++ b/data/remotes.d/meson.build
+@@ -12,7 +12,7 @@ if build_standalone and get_option('lvfs') != 'false'
+     configuration: con3,
+     install: true,
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+   )
+   configure_file(
+     input: 'lvfs-testing.conf',
+@@ -20,7 +20,7 @@ if build_standalone and get_option('lvfs') != 'false'
+     configuration: con3,
+     install: true,
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+   )
+   i18n.merge_file(
+     input: 'lvfs.metainfo.xml',
+@@ -59,7 +59,7 @@ configure_file(
+   configuration: con2,
+   install: get_option('vendor_metadata'),
+   install_tag: 'runtime',
+-  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+ )
+ configure_file(
+   input: 'vendor-directory.conf',
+@@ -67,5 +67,5 @@ configure_file(
+   configuration: con2,
+   install: true,
+   install_tag: 'runtime',
+-  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
++  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
+ )
+diff --git a/docs/meson.build b/docs/meson.build
+index 787b4387c..b3144757f 100644
+--- a/docs/meson.build
++++ b/docs/meson.build
+@@ -196,7 +196,7 @@ if build_docs
+     build_by_default: true,
+     install: true,
+     install_tag: 'doc',
+-    install_dir: join_paths(datadir, 'doc'),
++    install_dir: join_paths(sysconfdir_install, 'doc'),
+   )
+ 
+   subdir('hsi-tests.d')
+@@ -247,7 +247,7 @@ if build_docs
+     build_by_default: true,
+     install: true,
+     install_tag: 'doc',
+-    install_dir: join_paths(datadir, 'doc'),
++    install_dir: join_paths(sysconfdir_install, 'doc'),
+   )
+   man_cmd = []
+   foreach man : man_md
+@@ -260,36 +260,36 @@ if build_docs
+     command: [generate_index, '@INPUT@', '-o', '@OUTPUT@', man_cmd],
+     install: true,
+     install_tag: 'doc',
+-    install_dir: join_paths(datadir, 'doc', 'fwupd'),
++    install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
+   )
+   if hsi
+     install_data(
+       ['hsi.html'],
+       install_tag: 'doc',
+-      install_dir: join_paths(datadir, 'doc', 'fwupd'),
++      install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
+     )
+   endif
+   install_data(
+     ['urlmap_fwupd.js'],
+     install_tag: 'doc',
+-    install_dir: join_paths(datadir, 'doc', 'libfwupd'),
++    install_dir: join_paths(sysconfdir_install, 'doc', 'libfwupd'),
+   )
+   install_data(
+     ['urlmap_fwupdplugin.js'],
+     install_tag: 'doc',
+-    install_dir: join_paths(datadir, 'doc', 'libfwupdplugin'),
++    install_dir: join_paths(sysconfdir_install, 'doc', 'libfwupdplugin'),
+   )
+   #make devhelp work
+   install_symlink(
+     'libfwupd',
+     install_tag: 'doc',
+-    install_dir: join_paths(datadir, 'doc', 'fwupd'),
++    install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
+     pointing_to: join_paths('..', 'libfwupd'),
+   )
+   install_symlink(
+     'libfwupdplugin',
+     install_tag: 'doc',
+-    install_dir: join_paths(datadir, 'doc', 'fwupd'),
++    install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
+     pointing_to: join_paths('..', 'libfwupdplugin'),
+   )
+ endif
+diff --git a/meson.build b/meson.build
+index ca431980b..d9bab5264 100644
+--- a/meson.build
++++ b/meson.build
+@@ -246,6 +246,12 @@ endif
+ mandir = join_paths(prefix, get_option('mandir'))
+ localedir = join_paths(prefix, get_option('localedir'))
+ 
++if get_option('sysconfdir_install') != ''
++  sysconfdir_install = join_paths(prefix, get_option('sysconfdir_install'))
++else
++  sysconfdir_install = sysconfdir
++endif
++
+ diffcmd = find_program('diff')
+ gio = dependency(
+   'gio-2.0',
+diff --git a/meson_options.txt b/meson_options.txt
+index 63c8d288d..04f6651e6 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -7,6 +7,11 @@ option('bluez',
+   type: 'feature',
+   description: 'BlueZ support',
+ )
++option('sysconfdir_install',
++  type: 'string',
++  value: '',
++  description: 'sysconfdir to use during installation'
++)
+ option('build',
+   type: 'combo',
+   choices: [
+diff --git a/plugins/uefi-capsule/meson.build b/plugins/uefi-capsule/meson.build
+index 647ace53e..4ee0192df 100644
+--- a/plugins/uefi-capsule/meson.build
++++ b/plugins/uefi-capsule/meson.build
+@@ -23,7 +23,7 @@ if host_machine.system() == 'linux'
+     configuration: con2,
+     install: true,
+     install_tag: 'runtime',
+-    install_dir: join_paths(sysconfdir, 'grub.d')
++    install_dir: join_paths(sysconfdir_install, 'grub.d')
+   )
+ elif host_machine.system() == 'freebsd'
+   backend_srcs += 'fu-uefi-capsule-backend-freebsd.c'
+@@ -98,7 +98,7 @@ if get_option('plugin_uefi_capsule_splash')
+     ],
+     install: true,
+     install_tag: 'runtime',
+-    install_dir: join_paths(datadir, 'fwupd'),
++    install_dir: join_paths(sysconfdir_install, 'fwupd'),
+   )
+ endif
+ 
diff --git a/pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch b/pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch
new file mode 100644
index 000000000000..77e80ac8bcf6
--- /dev/null
+++ b/pkgs/by-name/fw/fwupd/0004-Get-the-efi-app-from-fwupd-efi.patch
@@ -0,0 +1,22 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: r-vdp <ramses@well-founded.dev>
+Date: Mon, 28 Oct 2024 12:08:49 +0100
+Subject: [PATCH] Get the efi app from fwupd-efi
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index d9bab5264..ee91d34b0 100644
+--- a/meson.build
++++ b/meson.build
+@@ -650,7 +650,7 @@ endif
+ 
+ # EFI
+ if build_standalone
+-  efi_app_location = join_paths(libexecdir, 'fwupd', 'efi')
++  efi_app_location = join_paths(dependency('fwupd-efi').get_variable(pkgconfig: 'prefix'), 'libexec', 'fwupd', 'efi')
+   conf.set_quoted('EFI_APP_LOCATION', efi_app_location)
+ endif
+ 
diff --git a/pkgs/by-name/fw/fwupd/add-option-for-installation-sysconfdir.patch b/pkgs/by-name/fw/fwupd/add-option-for-installation-sysconfdir.patch
deleted file mode 100644
index 2779308ebca1..000000000000
--- a/pkgs/by-name/fw/fwupd/add-option-for-installation-sysconfdir.patch
+++ /dev/null
@@ -1,222 +0,0 @@
-commit 56507892ff7a03ed283d7fd2d7ff2000fc9c17d7
-Author: r-vdp <ramses@well-founded.dev>
-Date:   Tue Oct 15 11:46:38 2024 +0200
-
-    Add option for installation sysconfdir
-
-diff --git a/data/bios-settings.d/meson.build b/data/bios-settings.d/meson.build
-index 2a2a07016..99df55afb 100644
---- a/data/bios-settings.d/meson.build
-+++ b/data/bios-settings.d/meson.build
-@@ -2,6 +2,6 @@ if build_standalone and host_machine.system() == 'linux'
-   install_data(
-     'README.md',
-     install_tag: 'doc',
--    install_dir: join_paths(sysconfdir, 'fwupd', 'bios-settings.d'),
-+    install_dir: join_paths(datadir, 'fwupd', 'bios-settings.d'),
-   )
- endif
-diff --git a/data/meson.build b/data/meson.build
-index 5716669f0..78e754f40 100644
---- a/data/meson.build
-+++ b/data/meson.build
-@@ -29,7 +29,7 @@ if build_standalone
-   install_data(
-     ['fwupd.conf'],
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'fwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'fwupd'),
-     install_mode: 'rw-r-----',
-   )
-   plugin_quirks += files('cfi.quirk', 'ds20.quirk', 'power.quirk', 'vendors.quirk')
-diff --git a/data/pki/meson.build b/data/pki/meson.build
-index 5b962adf1..b6575f7e4 100644
---- a/data/pki/meson.build
-+++ b/data/pki/meson.build
-@@ -12,12 +12,12 @@ if supported_gpg
-   install_data(
-     ['GPG-KEY-Linux-Foundation-Firmware', 'GPG-KEY-Linux-Vendor-Firmware-Service'],
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'pki', 'fwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd'),
-   )
-   install_data(
-     ['GPG-KEY-Linux-Foundation-Metadata', 'GPG-KEY-Linux-Vendor-Firmware-Service'],
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata'),
-+    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata'),
-   )
- endif
- 
-@@ -25,11 +25,11 @@ if supported_pkcs7
-   install_data(
-     ['LVFS-CA.pem'],
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'pki', 'fwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd'),
-   )
-   install_data(
-     ['LVFS-CA.pem'],
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'pki', 'fwupd-metadata'),
-+    install_dir: join_paths(sysconfdir_install, 'pki', 'fwupd-metadata'),
-   )
- endif
-diff --git a/data/remotes.d/meson.build b/data/remotes.d/meson.build
-index b8d24c267..0dd4ad32a 100644
---- a/data/remotes.d/meson.build
-+++ b/data/remotes.d/meson.build
-@@ -12,7 +12,7 @@ if build_standalone and get_option('lvfs') != 'false'
-     configuration: con3,
-     install: true,
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
-   )
-   configure_file(
-     input: 'lvfs-testing.conf',
-@@ -20,7 +20,7 @@ if build_standalone and get_option('lvfs') != 'false'
-     configuration: con3,
-     install: true,
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+    install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
-   )
-   i18n.merge_file(
-     input: 'lvfs.metainfo.xml',
-@@ -59,7 +59,7 @@ configure_file(
-   configuration: con2,
-   install: get_option('vendor_metadata'),
-   install_tag: 'runtime',
--  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
- )
- configure_file(
-   input: 'vendor-directory.conf',
-@@ -67,5 +67,5 @@ configure_file(
-   configuration: con2,
-   install: true,
-   install_tag: 'runtime',
--  install_dir: join_paths(sysconfdir, 'fwupd', 'remotes.d'),
-+  install_dir: join_paths(sysconfdir_install, 'fwupd', 'remotes.d'),
- )
-diff --git a/docs/meson.build b/docs/meson.build
-index 787b4387c..b3144757f 100644
---- a/docs/meson.build
-+++ b/docs/meson.build
-@@ -196,7 +196,7 @@ if build_docs
-     build_by_default: true,
-     install: true,
-     install_tag: 'doc',
--    install_dir: join_paths(datadir, 'doc'),
-+    install_dir: join_paths(sysconfdir_install, 'doc'),
-   )
- 
-   subdir('hsi-tests.d')
-@@ -247,7 +247,7 @@ if build_docs
-     build_by_default: true,
-     install: true,
-     install_tag: 'doc',
--    install_dir: join_paths(datadir, 'doc'),
-+    install_dir: join_paths(sysconfdir_install, 'doc'),
-   )
-   man_cmd = []
-   foreach man : man_md
-@@ -260,36 +260,36 @@ if build_docs
-     command: [generate_index, '@INPUT@', '-o', '@OUTPUT@', man_cmd],
-     install: true,
-     install_tag: 'doc',
--    install_dir: join_paths(datadir, 'doc', 'fwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
-   )
-   if hsi
-     install_data(
-       ['hsi.html'],
-       install_tag: 'doc',
--      install_dir: join_paths(datadir, 'doc', 'fwupd'),
-+      install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
-     )
-   endif
-   install_data(
-     ['urlmap_fwupd.js'],
-     install_tag: 'doc',
--    install_dir: join_paths(datadir, 'doc', 'libfwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'doc', 'libfwupd'),
-   )
-   install_data(
-     ['urlmap_fwupdplugin.js'],
-     install_tag: 'doc',
--    install_dir: join_paths(datadir, 'doc', 'libfwupdplugin'),
-+    install_dir: join_paths(sysconfdir_install, 'doc', 'libfwupdplugin'),
-   )
-   #make devhelp work
-   install_symlink(
-     'libfwupd',
-     install_tag: 'doc',
--    install_dir: join_paths(datadir, 'doc', 'fwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
-     pointing_to: join_paths('..', 'libfwupd'),
-   )
-   install_symlink(
-     'libfwupdplugin',
-     install_tag: 'doc',
--    install_dir: join_paths(datadir, 'doc', 'fwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'doc', 'fwupd'),
-     pointing_to: join_paths('..', 'libfwupdplugin'),
-   )
- endif
-diff --git a/meson.build b/meson.build
-index ca431980b..d9bab5264 100644
---- a/meson.build
-+++ b/meson.build
-@@ -246,6 +246,12 @@ endif
- mandir = join_paths(prefix, get_option('mandir'))
- localedir = join_paths(prefix, get_option('localedir'))
- 
-+if get_option('sysconfdir_install') != ''
-+  sysconfdir_install = join_paths(prefix, get_option('sysconfdir_install'))
-+else
-+  sysconfdir_install = sysconfdir
-+endif
-+
- diffcmd = find_program('diff')
- gio = dependency(
-   'gio-2.0',
-diff --git a/meson_options.txt b/meson_options.txt
-index 63c8d288d..04f6651e6 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -7,6 +7,11 @@ option('bluez',
-   type: 'feature',
-   description: 'BlueZ support',
- )
-+option('sysconfdir_install',
-+  type: 'string',
-+  value: '',
-+  description: 'sysconfdir to use during installation'
-+)
- option('build',
-   type: 'combo',
-   choices: [
-diff --git a/plugins/uefi-capsule/meson.build b/plugins/uefi-capsule/meson.build
-index 647ace53e..4ee0192df 100644
---- a/plugins/uefi-capsule/meson.build
-+++ b/plugins/uefi-capsule/meson.build
-@@ -23,7 +23,7 @@ if host_machine.system() == 'linux'
-     configuration: con2,
-     install: true,
-     install_tag: 'runtime',
--    install_dir: join_paths(sysconfdir, 'grub.d')
-+    install_dir: join_paths(sysconfdir_install, 'grub.d')
-   )
- elif host_machine.system() == 'freebsd'
-   backend_srcs += 'fu-uefi-capsule-backend-freebsd.c'
-@@ -98,7 +98,7 @@ if get_option('plugin_uefi_capsule_splash')
-     ],
-     install: true,
-     install_tag: 'runtime',
--    install_dir: join_paths(datadir, 'fwupd'),
-+    install_dir: join_paths(sysconfdir_install, 'fwupd'),
-   )
- endif
- 
diff --git a/pkgs/by-name/fw/fwupd/efi-app-path.patch b/pkgs/by-name/fw/fwupd/efi-app-path.patch
deleted file mode 100644
index 5014c6c65600..000000000000
--- a/pkgs/by-name/fw/fwupd/efi-app-path.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-commit f60f2bf6dd4961bdda742f590bf2d7871db6cdab
-Author: r-vdp <ramses@well-founded.dev>
-Date:   Mon Oct 28 12:08:49 2024 +0100
-
-    Get the efi app from fwupd-efi
-
-diff --git a/meson.build b/meson.build
-index d9bab5264..ee91d34b0 100644
---- a/meson.build
-+++ b/meson.build
-@@ -650,7 +650,7 @@ endif
- 
- # EFI
- if build_standalone
--  efi_app_location = join_paths(libexecdir, 'fwupd', 'efi')
-+  efi_app_location = join_paths(dependency('fwupd-efi').get_variable(pkgconfig: 'prefix'), 'libexec', 'fwupd', 'efi')
-   conf.set_quoted('EFI_APP_LOCATION', efi_app_location)
- endif
- 
diff --git a/pkgs/by-name/fw/fwupd/install-fwupdplugin-to-out.patch b/pkgs/by-name/fw/fwupd/install-fwupdplugin-to-out.patch
deleted file mode 100644
index 09f562ad28e5..000000000000
--- a/pkgs/by-name/fw/fwupd/install-fwupdplugin-to-out.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-commit 3ffe2d7842b62986e2267e6542068e6356b06fdf
-Author: r-vdp <ramses@well-founded.dev>
-Date:   Mon Oct 28 12:07:51 2024 +0100
-
-    Install fwupdplugin to out
-
-diff --git a/meson.build b/meson.build
-index 3a163331e..cb66be0cc 100644
---- a/meson.build
-+++ b/meson.build
-@@ -733,7 +733,7 @@ if build_standalone
-   if host_machine.system() == 'windows'
-     libdir_pkg = bindir
-   else
--    libdir_pkg = join_paths(libdir, 'fwupd-@0@'.format(fwupd_version))
-+    libdir_pkg = join_paths(prefix, 'lib', 'fwupd-@0@'.format(fwupd_version))
-   endif
-   conf.set_quoted('FWUPD_LIBDIR_PKG', libdir_pkg)
- endif
diff --git a/pkgs/by-name/fw/fwupd/installed-tests-path.patch b/pkgs/by-name/fw/fwupd/installed-tests-path.patch
deleted file mode 100644
index f5786fe79e92..000000000000
--- a/pkgs/by-name/fw/fwupd/installed-tests-path.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-commit 954e41500e1b409a24fca43ae3bdc1c6a890db48
-Author: r-vdp <ramses@well-founded.dev>
-Date:   Tue Oct 15 14:49:53 2024 +0200
-
-    Add output for installed tests
-
-diff --git a/data/tests/meson.build b/data/tests/meson.build
-index 3eba65eea..cf3931bb7 100644
---- a/data/tests/meson.build
-+++ b/data/tests/meson.build
-@@ -122,7 +122,7 @@ configure_file(
-   configuration: con2,
-   install: true,
-   install_tag: 'tests',
--  install_dir: join_paths(datadir, 'fwupd', 'remotes.d'),
-+  install_dir: join_paths(get_option('installed_test_prefix'), 'etc', 'fwupd', 'remotes.d'),
- )
- 
- if umockdev_integration_tests.allowed()
-diff --git a/meson.build b/meson.build
-index cb66be0cc..ca431980b 100644
---- a/meson.build
-+++ b/meson.build
-@@ -239,8 +239,8 @@ else
-   datadir = join_paths(prefix, get_option('datadir'))
-   sysconfdir = join_paths(prefix, get_option('sysconfdir'))
-   localstatedir = join_paths(prefix, get_option('localstatedir'))
--  installed_test_bindir = join_paths(libexecdir, 'installed-tests', meson.project_name())
--  installed_test_datadir = join_paths(datadir, 'installed-tests', meson.project_name())
-+  installed_test_bindir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', meson.project_name())
-+  installed_test_datadir = join_paths(get_option('installed_test_prefix'), 'share', 'installed-tests', meson.project_name())
-   daemon_dir = join_paths(libexecdir, 'fwupd')
- endif
- mandir = join_paths(prefix, get_option('mandir'))
-@@ -721,6 +721,7 @@ gnome = import('gnome')
- i18n = import('i18n')
- 
- conf.set_quoted('FWUPD_PREFIX', prefix)
-+conf.set_quoted('FWUPD_INSTALLED_TEST_PREFIX', get_option('installed_test_prefix'))
- conf.set_quoted('FWUPD_BINDIR', bindir)
- conf.set_quoted('FWUPD_LIBDIR', libdir)
- conf.set_quoted('FWUPD_LIBEXECDIR', libexecdir)
-diff --git a/meson_options.txt b/meson_options.txt
-index 40103c03e..63c8d288d 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -174,6 +174,10 @@ option('systemd_unit_user',
-   value: 'fwupd-refresh',
-   description: 'User account to use for fwupd-refresh.service (empty for DynamicUser)',
- )
-+option('installed_test_prefix',
-+  type: 'string',
-+  description: 'Prefix for installed tests'
-+)
- option('tests',
-   type: 'boolean',
-   value: true,
-diff --git a/src/tests/host-emulate/meson.build b/src/tests/host-emulate/meson.build
-index c36da65cd..f0b70d4d6 100644
---- a/src/tests/host-emulate/meson.build
-+++ b/src/tests/host-emulate/meson.build
-@@ -9,7 +9,7 @@ if build_standalone
-       command: [gzip, '-k', '--stdout', '@INPUT@'],
-       install: true,
-       install_tag: 'tests',
--      install_dir: join_paths(datadir, 'fwupd', 'host-emulate.d'),
-+      install_dir: join_paths(get_option('installed_test_prefix'), 'etc', 'fwupd', 'host-emulate.d'),
-     )
-   endforeach
- endif
diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 92e6b11f9a22..278578e9a111 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -158,21 +158,21 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # Install plug-ins and libfwupdplugin to $out output,
     # they are not really part of the library.
-    ./install-fwupdplugin-to-out.patch
+    ./0001-Install-fwupdplugin-to-out.patch
 
     # Installed tests are installed to different output
     # we also cannot have fwupd-tests.conf in $out/etc since it would form a cycle.
-    ./installed-tests-path.patch
+    ./0002-Add-output-for-installed-tests.patch
 
     # Since /etc is the domain of NixOS, not Nix,
     # we cannot install files there.
     # Let’s install the files to $prefix/etc
     # while still reading them from /etc.
     # NixOS module for fwupd will take take care of copying the files appropriately.
-    ./add-option-for-installation-sysconfdir.patch
+    ./0003-Add-option-for-installation-sysconfdir.patch
 
     # EFI capsule is located in fwupd-efi now.
-    ./efi-app-path.patch
+    ./0004-Get-the-efi-app-from-fwupd-efi.patch
   ];
 
   postPatch = ''
