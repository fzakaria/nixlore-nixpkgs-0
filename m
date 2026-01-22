From: "dbeley" <6568955+dbeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upower: 1.90.10 -> 1.91.0
Date: Thu, 22 Jan 2026 20:01:56 +0000
Message-ID: <482789.patch.7695b77f3d04@nixpkgs.nixlore.dev>
In-Reply-To: <482789@nixpkgs.nixlore.dev>
References: <482789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482789/commits/7695b77f3d046a7adb7805530cecb76b105d9359
X-GitHub-Login: dbeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../up/upower/installed-tests-path.patch      | 46 +++++++++----------
 pkgs/by-name/up/upower/package.nix            |  4 +-
 2 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/up/upower/installed-tests-path.patch b/pkgs/by-name/up/upower/installed-tests-path.patch
index 367f3eab096b..d787b559a39d 100644
--- a/pkgs/by-name/up/upower/installed-tests-path.patch
+++ b/pkgs/by-name/up/upower/installed-tests-path.patch
@@ -1,10 +1,10 @@
 diff --git a/meson_options.txt b/meson_options.txt
-index eec3659..f064a1b 100644
+index 7220d2f..92fa778 100644
 --- a/meson_options.txt
 +++ b/meson_options.txt
 @@ -6,6 +6,10 @@ option('gtk-doc',
         type : 'boolean',
-        value : 'true',
+        value : true,
         description : 'Build developer documentation')
 +option('installed_test_prefix',
 +       type: 'string',
@@ -14,10 +14,10 @@ index eec3659..f064a1b 100644
         type : 'feature',
         value : 'auto',
 diff --git a/src/meson.build b/src/meson.build
-index a2352ac..c1f25ac 100644
+index bf36c2d..2419ac2 100644
 --- a/src/meson.build
 +++ b/src/meson.build
-@@ -85,6 +85,7 @@ install_subdir('does-not-exist', install_dir: historydir, strip_directory : true
+@@ -90,6 +90,7 @@ install_emptydir(historydir)
  
  cdata = configuration_data()
  cdata.set('libexecdir', get_option('prefix') / get_option('libexecdir'))
@@ -25,26 +25,26 @@ index a2352ac..c1f25ac 100644
  cdata.set('historydir', historydir)
  
  configure_file(
-@@ -147,16 +148,16 @@ if os_backend == 'linux' and gobject_introspection.found()
-         'linux/integration-test.py',
-         'linux/output_checker.py',
-       ],
--      install_dir: get_option('prefix') / get_option('libexecdir') / 'upower'
-+      install_dir: get_option('installed_test_prefix') / 'libexec' / 'upower'
-     )
-     install_subdir('linux/tests/',
--      install_dir: get_option('prefix') / get_option('libexecdir') / 'upower'
-+      install_dir: get_option('installed_test_prefix') / 'libexec' / 'upower'
-     )
+@@ -154,16 +155,16 @@ if os_backend == 'linux' and gobject_introspection.found()
+             'linux/integration-test.py',
+             'linux/output_checker.py',
+           ],
+-          install_dir: get_option('prefix') / get_option('libexecdir') / 'upower'
++          install_dir: get_option('installed_test_prefix') / 'libexec' / 'upower'
+         )
+         install_subdir('linux/tests/',
+-          install_dir: get_option('prefix') / get_option('libexecdir') / 'upower'
++          install_dir: get_option('installed_test_prefix') / 'libexec' / 'upower'
+         )
  
-     configure_file(
-       input: 'upower-integration.test.in',
-       output: 'upower-integration.test',
--      install_dir: get_option('datadir') / 'installed-tests' / 'upower',
-+      install_dir: get_option('installed_test_prefix') / 'share' / 'installed-tests' / 'upower',
-       configuration: cdata
-     )
- endif
+         configure_file(
+           input: 'upower-integration.test.in',
+           output: 'upower-integration.test',
+-          install_dir: get_option('datadir') / 'installed-tests' / 'upower',
++          install_dir: get_option('installed_test_prefix') / 'libexec' / 'upower',
+           configuration: cdata
+         )
+     endif
 diff --git a/src/upower-integration.test.in b/src/upower-integration.test.in
 index 151ded0..b0a9bec 100644
 --- a/src/upower-integration.test.in
diff --git a/pkgs/by-name/up/upower/package.nix b/pkgs/by-name/up/upower/package.nix
index cd8b8c27f487..56fcb2d9d919 100644
--- a/pkgs/by-name/up/upower/package.nix
+++ b/pkgs/by-name/up/upower/package.nix
@@ -38,7 +38,7 @@ assert withDocs -> withIntrospection;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "upower";
-  version = "1.90.10";
+  version = "1.91.0";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "upower";
     repo = "upower";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-08lAt91RJ/sFIGlq1gfn4wUiwNxWyTO+pX41HKzQTG8=";
+    hash = "sha256-naKklfBtwBorfSLPLc/XYC4M22G6X5So4Q3SXZtT4pI=";
   };
 
   patches =
