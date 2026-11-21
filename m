From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-pam: allow building with SELinux support
Date: Sat, 21 Nov 2026 14:50:04 +0000
Message-ID: <591351.patch.6bf5ea804d6a@nixpkgs.nixlore.dev>
In-Reply-To: <591351@nixpkgs.nixlore.dev>
References: <591351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591351/commits/6bf5ea804d6ab30da59cd7c07aadcd312115af38
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix         | 10 ++++++++-
 .../li/linux-pam/selinux-lockdir.patch        | 22 +++++++++++++++++++
 2 files changed, 31 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/linux-pam/selinux-lockdir.patch

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index 0da213b857c0..f8500bfac010 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -20,6 +20,7 @@
   docbook5,
   libxslt,
   libxml2,
+  libselinux,
   w3m-batch,
   findXMLCatalogs,
   docbook_xsl_ns,
@@ -30,6 +31,7 @@
     # cross-compilation only works from platforms with linux headers
     && lib.meta.availableOn stdenv.buildPlatform linuxHeaders,
   debugMode ? false, # warning: slower execution due to debug makes VM tests fail!
+  withSelinux ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://github.com/linux-pam/linux-pam/commit/dd62bac17221911106de165607c6925ea54b18d1.patch?full_index=1";
       hash = "sha256-ddgDYdVfdXfTaMFV1hO3RJX9w1NHmE7yi3PxsHOdpvY=";
     })
+  ]
+  ++ lib.optionals withSelinux [
+    ./selinux-lockdir.patch
   ];
 
   # patching unix_chkpwd is required as the nix store entry does not have the necessary bits
@@ -95,6 +100,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withLogind [
     systemdLibs
+  ]
+  ++ lib.optionals withSelinux [
+    libselinux
   ];
 
   enableParallelBuilding = true;
@@ -108,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "sysconfdir" "etc") # relative to meson prefix, which is $out
     (lib.mesonEnable "elogind" false)
     (lib.mesonEnable "econf" false)
-    (lib.mesonEnable "selinux" false)
+    (lib.mesonEnable "selinux" withSelinux)
     (lib.mesonEnable "nis" false)
     (lib.mesonBool "xtests" false)
     (lib.mesonBool "examples" false)
diff --git a/pkgs/by-name/li/linux-pam/selinux-lockdir.patch b/pkgs/by-name/li/linux-pam/selinux-lockdir.patch
new file mode 100644
index 000000000000..da07186041d7
--- /dev/null
+++ b/pkgs/by-name/li/linux-pam/selinux-lockdir.patch
@@ -0,0 +1,22 @@
+--- a/modules/module-meson.build
++++ b/modules/module-meson.build
+@@ -73,7 +73,7 @@
+     subdir_done()
+   endif
+   pam_module_deps += [libselinux]
+-  sepermit_lockdir = localstatedir / 'run' / 'sepermit'
++  sepermit_lockdir = '/run/sepermit'
+   pam_module_c_args += ['-DSEPERMIT_LOCKDIR="@0@"'.format(sepermit_lockdir)]
+ endif
+ if module == 'pam_setquota'
+@@ -397,10 +397,6 @@
+     install_dir: vendor_sconfigdir,
+     install_tag: 'config',
+   )
+-  install_emptydir(
+-    sepermit_lockdir,
+-    install_tag: 'config',
+-  )
+ endif
+ if module == 'pam_time'
+   install_data(
