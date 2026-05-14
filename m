From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] malcontent: 0.13.1 -> 0.14.0
Date: Thu, 14 May 2026 20:14:19 +0000
Message-ID: <520192.patch.d1fd4ae81474@nixpkgs.nixlore.dev>
In-Reply-To: <520192@nixpkgs.nixlore.dev>
References: <520192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520192/commits/d1fd4ae81474ae3b9859f921621e35f857c588d1
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../malcontent/better-separation.patch        | 48 ++++++++-----------
 .../libraries/malcontent/default.nix          | 28 ++++++++++-
 .../malcontent/installed-tests-path.patch     | 46 +++++++++++++-----
 pkgs/development/libraries/malcontent/ui.nix  | 15 ++++++
 4 files changed, 95 insertions(+), 42 deletions(-)

diff --git a/pkgs/development/libraries/malcontent/better-separation.patch b/pkgs/development/libraries/malcontent/better-separation.patch
index 24effe9dde04..841c5ac049df 100644
--- a/pkgs/development/libraries/malcontent/better-separation.patch
+++ b/pkgs/development/libraries/malcontent/better-separation.patch
@@ -1,33 +1,10 @@
-commit 05666e70f1ef63632aea8b1aed84351a6e30d0d5
-Author: Jan Tojnar <jtojnar@gmail.com>
-Date:   Thu Jul 23 18:49:03 2020 +0200
-
-    Improve separation between malcontent and malcontent-ui packages
-    
-    These artefacts go into both packages by default:
-    
-    * malcontent-control – a CLI tool
-    * PAM module
-    * gettext locale data
-    * help pages ✨
-    * AccountService/D-Bus interfaces
-    * Polkit com.endlessm.ParentalControls rules and policy
-    
-    Items marked with ✨ will go to ui package, while the rest is installed with the base library.
-    
-    See also the packaging done by upstream in Endless:
-    https://github.com/endlessm/malcontent/tree/5482b7eb99aee9b8c344629bc078e193d3c26ffc/debian
-    
-    Cannot upstream this since they are worried about maintainability:
-    https://gitlab.freedesktop.org/pwithnall/malcontent/merge_requests/38#note_437946
-
 diff --git a/meson.build b/meson.build
-index 038dd35..e3c77f0 100644
+index e5b33ad..c115ca4 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -123,9 +123,8 @@ test_env = [
-   'LC_ALL=C.UTF-8',
- ]
+@@ -175,9 +175,8 @@ add_project_arguments([
+   '-DADW_VERSION_MAX_ALLOWED=ADW_ENCODE_VERSION(1,6,0)',
+ ], language: 'c')
  
 -subdir('accounts-service')
 -subdir('help')
@@ -36,12 +13,16 @@ index 038dd35..e3c77f0 100644
    subdir('libmalcontent')
  else
    libmalcontent_api_version = '0'
-@@ -143,14 +142,19 @@ if get_option('ui').enabled()
+@@ -196,22 +195,27 @@ if get_option('ui').enabled()
    )
    subdir('libmalcontent-ui')
  endif
+-subdir('libmalcontent-timer')
+-subdir('libmalcontent-web')
 -subdir('malcontent-client')
 +if not get_option('use_system_libmalcontent')
++  subdir('libmalcontent-timer')
++  subdir('libmalcontent-web')
 +  subdir('malcontent-client')
 +endif
  if get_option('ui').enabled()
@@ -53,9 +34,20 @@ index 038dd35..e3c77f0 100644
      update_desktop_database: true,
    )
  endif
+-subdir('malcontent-timerd')
+-subdir('malcontent-timer-extension-agent')
+-subdir('malcontent-webd')
+-subdir('malcontent-webd-update')
+-subdir('nss')
 -subdir('pam')
 -subdir('po')
 +if not get_option('use_system_libmalcontent')
++  subdir('malcontent-timerd')
++  subdir('malcontent-timer-extension-agent')
++  subdir('malcontent-webd')
++  subdir('malcontent-webd-update')
++  subdir('nss')
 +  subdir('pam')
 +  subdir('po')
 +endif
+ subdir('tests')
diff --git a/pkgs/development/libraries/malcontent/default.nix b/pkgs/development/libraries/malcontent/default.nix
index 41e96c439e27..04f7c5890cda 100644
--- a/pkgs/development/libraries/malcontent/default.nix
+++ b/pkgs/development/libraries/malcontent/default.nix
@@ -17,11 +17,16 @@
   python3,
   nixosTests,
   malcontent-ui,
+  gi-docgen,
+  libgsystemservice,
+  tinycdb,
+  libsoup_3,
+  systemd,
 }:
 
 stdenv.mkDerivation rec {
   pname = "malcontent";
-  version = "0.13.1";
+  version = "0.14.0";
 
   outputs = [
     "bin"
@@ -38,7 +43,8 @@ stdenv.mkDerivation rec {
     owner = "pwithnall";
     repo = "malcontent";
     rev = version;
-    hash = "sha256-ekRi4yXu8u8t1AjyS3bD6tdqqnqtKyI6yZs+28LnfRY=";
+    hash = "sha256-r0tNWP2zbCyDH3G6OBiGc81CnUcwtXIlwbHPxNwqDRQ=";
+    fetchSubmodules = true;
   };
 
   patches = [
@@ -55,6 +61,7 @@ stdenv.mkDerivation rec {
     pkg-config
     gobject-introspection
     wrapGAppsNoGuiHook
+    gi-docgen
   ];
 
   buildInputs = [
@@ -63,6 +70,9 @@ stdenv.mkDerivation rec {
     pam
     polkit
     glib-testing
+    libgsystemservice
+    libsoup_3
+    systemd
     (python3.withPackages (
       pp: with pp; [
         pygobject3
@@ -87,6 +97,20 @@ stdenv.mkDerivation rec {
       --replace-fail "/bin/true" "${coreutils}/bin/true" \
       --replace-fail "/usr/bin/false" "${coreutils}/bin/false" \
       --replace-fail "/bin/false" "${coreutils}/bin/false"
+
+    tar -xzf ${tinycdb.src} -C subprojects
+    cp -r subprojects/packagefiles/tinycdb/* subprojects/tinycdb-0.81/
+
+    substituteInPlace malcontent-timerd/meson.build \
+      malcontent-timer-extension-agent/meson.build \
+      malcontent-webd/meson.build \
+      --replace-fail "dependency('systemd').get_variable(pkgconfig: 'sysusersdir')" "'${placeholder "out"}/lib/sysusers.d'"
+
+    substituteInPlace malcontent-timerd/meson.build \
+      malcontent-timer-extension-agent/meson.build \
+      malcontent-webd/meson.build \
+      malcontent-webd-update/meson.build \
+      --replace-fail "dependency('systemd').get_variable(pkgconfig: 'systemdsystemunitdir')" "'${placeholder "out"}/lib/systemd/system'"
   '';
 
   postInstall = ''
diff --git a/pkgs/development/libraries/malcontent/installed-tests-path.patch b/pkgs/development/libraries/malcontent/installed-tests-path.patch
index 5d26c0f864f8..2a06b61b0669 100644
--- a/pkgs/development/libraries/malcontent/installed-tests-path.patch
+++ b/pkgs/development/libraries/malcontent/installed-tests-path.patch
@@ -1,8 +1,8 @@
 diff --git a/libmalcontent/tests/meson.build b/libmalcontent/tests/meson.build
-index 610bc35..13e0713 100644
+index f8526de..54b9576 100644
 --- a/libmalcontent/tests/meson.build
 +++ b/libmalcontent/tests/meson.build
-@@ -72,9 +72,9 @@ test_programs = [
+@@ -81,9 +81,9 @@ test_programs = [
    ], deps],
  ]
  
@@ -14,15 +14,8 @@ index 610bc35..13e0713 100644
                                       'libmalcontent-' + libmalcontent_api_version)
  
  foreach program: test_programs
-@@ -105,4 +105,4 @@ foreach program: test_programs
-     env: envs,
-     args: ['--tap'],
-   )
--endforeach
-\ No newline at end of file
-+endforeach
 diff --git a/meson_options.txt b/meson_options.txt
-index d516c70..583cb94 100644
+index d77b8ea..dc351f3 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
 @@ -4,6 +4,12 @@ option(
@@ -38,11 +31,27 @@ index d516c70..583cb94 100644
  option(
    'pamlibdir',
    type: 'string',
+@@ -36,7 +42,7 @@ option(
+ option(
+   'timer_extension_agent_user',
+   type: 'string',
+-  # NOTE: Ideally this would be `malcontent-timer-extension-agent` to match
++  # NOTE: Ideally this would be malcontent-timer-extension-agent to match
+   # the binary, but various systems cap username length at 31 characters
+   value: 'malcontent-timer-ext-agent',
+   description: 'username to run the timer extension agent as',
+@@ -46,4 +52,4 @@ option(
+   type: 'string',
+   value: 'malcontent-webd',
+   description: 'username to run the web filtering daemon as',
+-)
+\ No newline at end of file
++)
 diff --git a/pam/tests/meson.build b/pam/tests/meson.build
-index 0560dcb..a74dab2 100644
+index c3d286e..1fbb1e4 100644
 --- a/pam/tests/meson.build
 +++ b/pam/tests/meson.build
-@@ -12,9 +12,9 @@ test_programs = [
+@@ -14,9 +14,9 @@ test_programs = [
    ['pam_malcontent', [], deps],
  ]
  
@@ -54,3 +63,16 @@ index 0560dcb..a74dab2 100644
                                       'libmalcontent-' + libmalcontent_api_version)
  
  foreach program: test_programs
+diff --git a/tests/lib/meson.build b/tests/lib/meson.build
+index af79e07..049ac3d 100644
+--- a/tests/lib/meson.build
++++ b/tests/lib/meson.build
+@@ -1,5 +1,8 @@
+ # Copyright 2025 GNOME Foundation, Inc.
+ # SPDX-License-Identifier: LGPL-2.1-or-later
++if enable_installed_tests
++  installed_tests_execdir = join_paths(get_option('installed_test_prefix'), 'libexec', 'installed-tests', 'libmalcontent-0')
++endif
+ 
+ if enable_installed_tests
+   install_data(
diff --git a/pkgs/development/libraries/malcontent/ui.nix b/pkgs/development/libraries/malcontent/ui.nix
index d26be906e648..8db4ebcb9c4b 100644
--- a/pkgs/development/libraries/malcontent/ui.nix
+++ b/pkgs/development/libraries/malcontent/ui.nix
@@ -18,6 +18,11 @@
   desktop-file-utils,
   polkit,
   glib-testing,
+  gi-docgen,
+  libgsystemservice,
+  tinycdb,
+  gnome-desktop,
+  json-glib,
 }:
 
 stdenv.mkDerivation {
@@ -29,6 +34,7 @@ stdenv.mkDerivation {
     "out"
     "lib"
     "dev"
+    "installedTests"
   ];
 
   patches = [
@@ -47,6 +53,7 @@ stdenv.mkDerivation {
     itstool
     desktop-file-utils
     wrapGAppsHook4
+    gi-docgen
   ];
 
   buildInputs = [
@@ -55,6 +62,9 @@ stdenv.mkDerivation {
     polkit
     glib-testing
     flatpak
+    libgsystemservice
+    gnome-desktop
+    json-glib
   ];
 
   propagatedBuildInputs = [
@@ -72,6 +82,11 @@ stdenv.mkDerivation {
     "-Dui=enabled"
   ];
 
+  postPatch = ''
+    tar -xzf ${tinycdb.src} -C subprojects
+    cp -r subprojects/packagefiles/tinycdb/* subprojects/tinycdb-0.81/
+  '';
+
   meta = {
     description = "UI components for parental controls library";
     mainProgram = "malcontent-control";
