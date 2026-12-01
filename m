From: "Philipp Schuster" <philipp.schuster@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvirt: 12.8.0 -> 12.10.0
Date: Tue, 01 Dec 2026 14:50:15 +0000
Message-ID: <596134.patch.f1004f5eb348@nixpkgs.nixlore.dev>
In-Reply-To: <596134@nixpkgs.nixlore.dev>
References: <596134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596134/commits/f1004f5eb348cc1fc233597e5b903f6c9422b6bf
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes CVE-2026-119151 [0].

libvirt 12.10.0 renames the meson option driver_secrets to driver_secret
and also adds driver_nodedev, driver_nwfilter, and driver_storage.
Before, these drivers were enabled just implicitly. We set
mesonAutoFeatures to "disabled", so enable them explicitly to keep the
previous driver set.

Starting with 12.10.0, libvirt installs a logrotate config for each
daemon (e.g. virtqemud, virtnetworkd). logrotate is the standard Linux
tool that periodically rotates, compresses, and deletes old log files.
These configs go to sysconfdir, which is /var/lib for us, and writing
there fails in the build sandbox. Extend our install prefix patch so that
these files go to $out, like the other config files.

[0]: https://libvirt.org/news.html

Assisted-by: Claude:Opus-5.5

On-behalf-of: SAP philipp.schuster@sap.com
Signed-off-by: Philipp Schuster <philipp.schuster@cyberus-technology.de>
---
 ...n-install-prefix-for-building-on-nix.patch | 85 ++++++++++---------
 pkgs/by-name/li/libvirt/package.nix           |  9 +-
 .../python-modules/libvirt-python/default.nix |  4 +-
 pkgs/top-level/perl-packages.nix              |  4 +-
 4 files changed, 57 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/li/libvirt/0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch b/pkgs/by-name/li/libvirt/0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
index 8d659b5ac622..971de83248af 100644
--- a/pkgs/by-name/li/libvirt/0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
+++ b/pkgs/by-name/li/libvirt/0001-meson-patch-in-an-install-prefix-for-building-on-nix.patch
@@ -1,4 +1,4 @@
-From 35b73ea944dea02983e0b891b760528adfa84839 Mon Sep 17 00:00:00 2001
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
 From: Stefan Kober <stefan.kober@cyberus-technology.de>
 Date: Tue, 3 Mar 2026 16:37:24 +0100
 Subject: [PATCH 1/2] meson: patch in an install prefix for building on nix
@@ -13,7 +13,7 @@ the nix store, but read them from the root filesystem.
  src/libxl/meson.build             | 18 ++++++-------
  src/locking/meson.build           |  8 +++---
  src/lxc/meson.build               | 10 ++++----
- src/meson.build                   | 18 ++++++-------
+ src/meson.build                   | 20 +++++++--------
  src/network/meson.build           | 14 +++++------
  src/node_device/meson.build       |  2 +-
  src/nwfilter/meson.build          |  6 ++---
@@ -25,13 +25,13 @@ the nix store, but read them from the root filesystem.
  src/storage/meson.build           |  6 ++---
  tools/meson.build                 |  2 +-
  tools/ssh-proxy/meson.build       |  2 +-
- 19 files changed, 91 insertions(+), 80 deletions(-)
+ 19 files changed, 92 insertions(+), 81 deletions(-)
 
 diff --git a/meson.build b/meson.build
-index 4478efd613..defba3869d 100644
+index 1fcdd4b..eb4ffc9 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -69,6 +69,8 @@ if host_machine.system() == 'windows'
+@@ -51,6 +51,8 @@ if host_machine.system() == 'windows'
    conf.set('WINVER', '0x0600') # Win Vista / Server 2008
  endif
  
@@ -40,7 +40,7 @@ index 4478efd613..defba3869d 100644
  
  # set various paths
  
-@@ -87,6 +89,13 @@ else
+@@ -69,6 +71,13 @@ else
    sysconfdir = prefix / get_option('sysconfdir')
  endif
  
@@ -55,7 +55,7 @@ index 4478efd613..defba3869d 100644
  # sysconfdir as this makes a lot of things break in testing situations
  if prefix == '/usr'
 diff --git a/meson_options.txt b/meson_options.txt
-index 32009ce710..17641414c0 100644
+index 476e87f..e1d8aad 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
 @@ -1,3 +1,5 @@
@@ -65,10 +65,10 @@ index 32009ce710..17641414c0 100644
  option('packager', type: 'string', value: '', description: 'Extra packager name')
  option('packager_version', type: 'string', value: '', description: 'Extra packager version')
 diff --git a/src/ch/meson.build b/src/ch/meson.build
-index 5ab3798cf8..39be032cc6 100644
+index aef2d86..4e14002 100644
 --- a/src/ch/meson.build
 +++ b/src/ch/meson.build
-@@ -84,8 +84,8 @@ if conf.has('WITH_CH')
+@@ -83,8 +83,8 @@ if conf.has('WITH_CH')
    }
  
    virt_install_dirs += [
@@ -81,7 +81,7 @@ index 5ab3798cf8..39be032cc6 100644
    ]
  endif
 diff --git a/src/interface/meson.build b/src/interface/meson.build
-index 3d2991315e..20f3266738 100644
+index 3d29913..20f3266 100644
 --- a/src/interface/meson.build
 +++ b/src/interface/meson.build
 @@ -59,6 +59,6 @@ if conf.has('WITH_INTERFACE')
@@ -93,7 +93,7 @@ index 3d2991315e..20f3266738 100644
    ]
  endif
 diff --git a/src/libxl/meson.build b/src/libxl/meson.build
-index e75a8f2fdb..d1800b4ea5 100644
+index e75a8f2..d1800b4 100644
 --- a/src/libxl/meson.build
 +++ b/src/libxl/meson.build
 @@ -81,14 +81,14 @@ if conf.has('WITH_LIBXL')
@@ -121,7 +121,7 @@ index e75a8f2fdb..d1800b4ea5 100644
    ]
  endif
 diff --git a/src/locking/meson.build b/src/locking/meson.build
-index f8d12c481f..f622fc9201 100644
+index f8d12c4..f622fc9 100644
 --- a/src/locking/meson.build
 +++ b/src/locking/meson.build
 @@ -247,14 +247,14 @@ if conf.has('WITH_LIBVIRTD')
@@ -144,7 +144,7 @@ index f8d12c481f..f622fc9201 100644
    endif
  endif
 diff --git a/src/lxc/meson.build b/src/lxc/meson.build
-index bf9afabc0f..6e9547000a 100644
+index bf9afab..6e95470 100644
 --- a/src/lxc/meson.build
 +++ b/src/lxc/meson.build
 @@ -190,10 +190,10 @@ if conf.has('WITH_LXC')
@@ -164,7 +164,7 @@ index bf9afabc0f..6e9547000a 100644
    ]
  endif
 diff --git a/src/meson.build b/src/meson.build
-index cab52ce7a3..308462a2da 100644
+index 4fdc130..88d9a0d 100644
 --- a/src/meson.build
 +++ b/src/meson.build
 @@ -222,7 +222,7 @@ openrc_init_files = []
@@ -176,7 +176,16 @@ index cab52ce7a3..308462a2da 100644
  
  # driver_source_files:
  #   driver source files to check
-@@ -699,7 +699,7 @@ endforeach
+@@ -300,7 +300,7 @@ foreach daemon : virt_daemons
+   )
+   install_data(
+     daemon_logrotate,
+-    install_dir: sysconfdir / 'logrotate.d',
++    install_dir: install_prefix + sysconfdir / 'logrotate.d',
+     rename: [ daemon['name'] ],
+   )
+ endforeach
+@@ -719,7 +719,7 @@ endforeach
  
  virt_conf_files += 'libvirt.conf'
  
@@ -185,7 +194,7 @@ index cab52ce7a3..308462a2da 100644
  install_data(virt_aug_files, install_dir: virt_aug_dir)
  
  # augeas_test_data:
-@@ -762,7 +762,7 @@ foreach data : virt_daemon_confs
+@@ -782,7 +782,7 @@ foreach data : virt_daemon_confs
      output: '@0@.conf'.format(data['name']),
      configuration: daemon_conf,
      install: true,
@@ -194,7 +203,7 @@ index cab52ce7a3..308462a2da 100644
    )
  
    if data.get('with_ip', false)
-@@ -911,7 +911,7 @@ if conf.has('WITH_LIBVIRTD')
+@@ -931,7 +931,7 @@ if conf.has('WITH_LIBVIRTD')
  
        install_data(
          init_file,
@@ -203,7 +212,7 @@ index cab52ce7a3..308462a2da 100644
          install_mode: 'rwxr-xr-x',
          rename: [ init['name'] ],
        )
-@@ -919,7 +919,7 @@ if conf.has('WITH_LIBVIRTD')
+@@ -939,7 +939,7 @@ if conf.has('WITH_LIBVIRTD')
        if init.has_key('confd')
          install_data(
            init['confd'],
@@ -212,7 +221,7 @@ index cab52ce7a3..308462a2da 100644
            rename: [ init['name'] ],
          )
        endif
-@@ -946,10 +946,10 @@ endif
+@@ -966,10 +966,10 @@ endif
  # Install empty directories
  
  virt_install_dirs += [
@@ -228,7 +237,7 @@ index cab52ce7a3..308462a2da 100644
  
  if conf.has('WITH_LIBVIRTD')
 diff --git a/src/network/meson.build b/src/network/meson.build
-index 7a98974852..3a285d4084 100644
+index 7a98974..3a285d4 100644
 --- a/src/network/meson.build
 +++ b/src/network/meson.build
 @@ -120,11 +120,11 @@ if conf.has('WITH_NETWORK')
@@ -264,7 +273,7 @@ index 7a98974852..3a285d4084 100644
    )
  
 diff --git a/src/node_device/meson.build b/src/node_device/meson.build
-index d66c02a0e2..f883b65431 100644
+index d66c02a..f883b65 100644
 --- a/src/node_device/meson.build
 +++ b/src/node_device/meson.build
 @@ -67,6 +67,6 @@ if conf.has('WITH_NODE_DEVICES')
@@ -276,10 +285,10 @@ index d66c02a0e2..f883b65431 100644
    ]
  endif
 diff --git a/src/nwfilter/meson.build b/src/nwfilter/meson.build
-index 9e8a4797c5..e0782a8fad 100644
+index 4d8abc7..50059a6 100644
 --- a/src/nwfilter/meson.build
 +++ b/src/nwfilter/meson.build
-@@ -66,9 +66,9 @@ if conf.has('WITH_NWFILTER')
+@@ -104,9 +104,9 @@ if conf.has('WITH_NWFILTER')
    }
  
    virt_install_dirs += [
@@ -293,7 +302,7 @@ index 9e8a4797c5..e0782a8fad 100644
  
    subdir('xml')
 diff --git a/src/nwfilter/xml/meson.build b/src/nwfilter/xml/meson.build
-index 0d96c54ebe..66c92a1016 100644
+index 0d96c54..66c92a1 100644
 --- a/src/nwfilter/xml/meson.build
 +++ b/src/nwfilter/xml/meson.build
 @@ -25,4 +25,4 @@ nwfilter_xml_files = [
@@ -303,7 +312,7 @@ index 0d96c54ebe..66c92a1016 100644
 -install_data(nwfilter_xml_files, install_dir: sysconfdir / 'libvirt' / 'nwfilter')
 +install_data(nwfilter_xml_files, install_dir: install_prefix + sysconfdir / 'libvirt' / 'nwfilter')
 diff --git a/src/qemu/meson.build b/src/qemu/meson.build
-index b4fb62f14f..421aa94561 100644
+index a94bc4f..e408603 100644
 --- a/src/qemu/meson.build
 +++ b/src/qemu/meson.build
 @@ -211,26 +211,26 @@ if conf.has('WITH_QEMU')
@@ -355,10 +364,10 @@ index b4fb62f14f..421aa94561 100644
    ]
  endif
 diff --git a/src/remote/meson.build b/src/remote/meson.build
-index e503263266..e0c660d8c9 100644
+index 7fdab1b..54416aa 100644
 --- a/src/remote/meson.build
 +++ b/src/remote/meson.build
-@@ -261,9 +261,9 @@ if conf.has('WITH_REMOTE')
+@@ -257,9 +257,9 @@ if conf.has('WITH_REMOTE')
      }
  
      virt_install_dirs += [
@@ -370,8 +379,8 @@ index e503263266..e0c660d8c9 100644
 +      install_prefix + runstatedir / 'libvirt' / 'common',
      ]
  
-     logrotate_conf = configuration_data({
-@@ -278,7 +278,7 @@ if conf.has('WITH_REMOTE')
+     driver_logrotate_conf = configuration_data({
+@@ -274,7 +274,7 @@ if conf.has('WITH_REMOTE')
        )
        install_data(
          log_file,
@@ -380,7 +389,7 @@ index e503263266..e0c660d8c9 100644
          rename: [ name ],
        )
      endforeach
-@@ -338,7 +338,7 @@ endif
+@@ -334,7 +334,7 @@ endif
  if conf.has('WITH_SASL')
    install_data(
      'libvirtd.sasl',
@@ -390,10 +399,10 @@ index e503263266..e0c660d8c9 100644
    )
  endif
 diff --git a/src/secret/meson.build b/src/secret/meson.build
-index cfcc861f4f..85b67a6e89 100644
+index e7b1ad9..36172c6 100644
 --- a/src/secret/meson.build
 +++ b/src/secret/meson.build
-@@ -79,8 +79,8 @@ if conf.has('WITH_SECRETS')
+@@ -81,8 +81,8 @@ if conf.has('WITH_SECRETS')
    }
  
    virt_install_dirs += [
@@ -406,10 +415,10 @@ index cfcc861f4f..85b67a6e89 100644
    ]
  endif
 diff --git a/src/security/apparmor/meson.build b/src/security/apparmor/meson.build
-index 09d9fac02c..ee0c74ceec 100644
+index 7585fb7..28c5dc9 100644
 --- a/src/security/apparmor/meson.build
 +++ b/src/security/apparmor/meson.build
-@@ -20,16 +20,16 @@ foreach name : apparmor_gen_profiles
+@@ -23,16 +23,16 @@ foreach name : apparmor_gen_profiles
      output: name,
      configuration: apparmor_gen_profiles_conf,
      install: true,
@@ -430,7 +439,7 @@ index 09d9fac02c..ee0c74ceec 100644
 +  install_dir: install_prefix + apparmor_dir / 'libvirt',
  )
 diff --git a/src/storage/meson.build b/src/storage/meson.build
-index f6f28757ef..2bf815fd03 100644
+index f6f2875..2bf815f 100644
 --- a/src/storage/meson.build
 +++ b/src/storage/meson.build
 @@ -124,9 +124,9 @@ if conf.has('WITH_STORAGE')
@@ -447,7 +456,7 @@ index f6f28757ef..2bf815fd03 100644
  endif
  
 diff --git a/tools/meson.build b/tools/meson.build
-index a099148d3c..bb39ad8ca8 100644
+index a099148..bb39ad8 100644
 --- a/tools/meson.build
 +++ b/tools/meson.build
 @@ -123,7 +123,7 @@ if conf.has('WITH_LOGIN_SHELL')
@@ -460,7 +469,7 @@ index a099148d3c..bb39ad8ca8 100644
    # Install the sysuser config for the setgid binary
    install_data(
 diff --git a/tools/ssh-proxy/meson.build b/tools/ssh-proxy/meson.build
-index e9f312fa25..95d5d8fe0b 100644
+index e9f312f..95d5d8f 100644
 --- a/tools/ssh-proxy/meson.build
 +++ b/tools/ssh-proxy/meson.build
 @@ -20,6 +20,6 @@ if conf.has('WITH_SSH_PROXY')
@@ -472,5 +481,5 @@ index e9f312fa25..95d5d8fe0b 100644
    )
  endif
 -- 
-2.53.0
+2.56.0
 
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index fd251c221873..1eff38483c6e 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -125,14 +125,14 @@ assert enableZfs -> isLinux;
 stdenv.mkDerivation rec {
   pname = "libvirt";
   # if you update, also bump <nixpkgs/pkgs/development/python-modules/libvirt/default.nix> and SysVirt in <nixpkgs/pkgs/top-level/perl-packages.nix>
-  version = "12.8.0";
+  version = "12.10.0";
 
   src = fetchFromGitLab {
     owner = "libvirt";
     repo = "libvirt";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-eN03AyrtLp0+vhqwzpHOyY6MeHOU3J0SNGM+MN2w4eI=";
+    hash = "sha256-iZ8KPXuTld60s67Rbg+AXwc8Axdt4QJxdW7DNbRPduI=";
   };
 
   patches = [
@@ -345,10 +345,13 @@ stdenv.mkDerivation rec {
       (driver "libxl" enableXen)
       (driver "lxc" isLinux)
       (driver "network" true)
+      (driver "nodedev" isLinux)
+      (driver "nwfilter" isLinux)
       (driver "openvz" isLinux)
       (driver "qemu" true)
       (driver "remote" true)
-      (driver "secrets" true)
+      (driver "secret" true)
+      (driver "storage" true)
       (driver "test" true)
       (driver "vbox" true)
       (driver "vmware" true)
diff --git a/pkgs/development/python-modules/libvirt-python/default.nix b/pkgs/development/python-modules/libvirt-python/default.nix
index a2e5d5ba417d..edf57d59a260 100644
--- a/pkgs/development/python-modules/libvirt-python/default.nix
+++ b/pkgs/development/python-modules/libvirt-python/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "libvirt-python";
-  version = "12.8.0";
+  version = "12.10.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "libvirt";
     repo = "libvirt-python";
     tag = "v${version}";
-    hash = "sha256-x6ThBAgTOa73kRcsomztqcTNQRpDRNfSYXKNH+SxSXU=";
+    hash = "sha256-UYRSDdiHIl03YVFiPwEHBhMgSxG+EduTcV0NWazzCm8=";
   };
 
   postPatch = ''
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 2d6f9753fc33..84aea0502d60 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -32902,12 +32902,12 @@ with self;
 
   SysVirt = buildPerlModule rec {
     pname = "Sys-Virt";
-    version = "12.7.0";
+    version = "12.9.0";
     src = fetchFromGitLab {
       owner = "libvirt";
       repo = "libvirt-perl";
       tag = "v${version}";
-      hash = "sha256-iGTS/0G5VG8iidwNclpJ/b93Rt2DxrRJxZZH8Fucz8M=";
+      hash = "sha256-gMTeJaGX5kbo0qt7/oGtZ4hzai0y3VvMVe64d40Zbb8=";
     };
     nativeBuildInputs = [ pkgs.pkg-config ];
     buildInputs = [
