From: "Andrew Plaza" <github@andrewplaza.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/18] libutil: gate macOS-only sources for iOS cross
Date: Tue, 21 Apr 2026 14:27:27 +0000
Message-ID: <512100.patch.64daabac65cb@nixpkgs.nixlore.dev>
In-Reply-To: <512100@nixpkgs.nixlore.dev>
References: <512100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512100/commits/64daabac65cbe30f0a7131f8b275092fb35598bd
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wipefs/tzbootuuid/tzlink need <sys/disk.h>, <tzfile.h>, or XPC marked
unavailable on iOS; gate on cc.has_header.
---
 .../darwin/by-name/li/libutil/meson.build.in  | 43 ++++++++++++-------
 1 file changed, 27 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/li/libutil/meson.build.in b/pkgs/os-specific/darwin/by-name/li/libutil/meson.build.in
index fa7f3610f532..ad61886f3134 100644
--- a/pkgs/os-specific/darwin/by-name/li/libutil/meson.build.in
+++ b/pkgs/os-specific/darwin/by-name/li/libutil/meson.build.in
@@ -10,32 +10,43 @@ cc = meson.get_compiler('c')
 cxx = meson.get_compiler('cpp')
 
 
+# MacOS and iOS compatible
+sources = [
+    'ExtentManager.cpp',
+    'expand_number.c',
+    'getmntopts.c',
+    'humanize_number.c',
+    'pidfile.c',
+    'realhostname.c',
+    'reexec_to_match_kernel.c',
+    'trimdomain.c',
+]
+
+# macOS-only
+if host_machine.system() == 'darwin'
+    sources += [
+        'wipefs.cpp',
+        'tzbootuuid.c',
+        'tzlink.c',
+        'tzlink.h',
+    ]
+endif
+
 # Libraries
 libutil = library(
     'util',
     darwin_versions : '1',
     install : true,
-    sources : [
-        'ExtentManager.cpp',
-        'expand_number.c',
-        'getmntopts.c',
-        'humanize_number.c',
-        'pidfile.c',
-        'realhostname.c',
-        'reexec_to_match_kernel.c',
-        'trimdomain.c',
-        'tzbootuuid.c',
-        'tzlink.c',
-        'tzlink.h',
-        'wipefs.cpp',
-    ],
+    sources : sources,
 )
 install_headers(
     'libutil.h',
     'mntopts.h',
-    'tzlink.h',
-    'wipefs.h',
 )
+# wipefs.h / tzlink.h declare symbols not compiled on iOS
+if host_machine.system() == 'darwin'
+    install_headers('wipefs.h', 'tzlink.h')
+endif
 install_man(
     'expand_number.3',
     'getmntopts.3',
