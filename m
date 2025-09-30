From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/61] darwin.system_cmds: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:45:09 +0000
Message-ID: <447364.patch.13be5191fb93@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/13be5191fb933f9ca8b773a7e9ed4ff352cc0cb5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system_cmds/meson.build.in                | 47 ++++++-------------
 .../system_cmds/meson.options                 |  1 -
 .../system_cmds/package.nix                   | 38 +++++++++++----
 3 files changed, 44 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.options

diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
index f12b3fe41b92..3263cdb2837c 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.build.in
@@ -15,9 +15,11 @@ add_project_arguments(
     '-DPRIVATE=1',
     # From bsd/sys/private_event.h in xnu
     '-Dkqueue_id_t=uint64_t',
+    # These are not defined automatically by Clang. Not having them defined causes compilation failures.
+    '-DTARGET_OS_EXCLAVECORE=0',
+    '-DTARGET_OS_EXCLAVEKIT=0',
     language : 'c',
 )
-sdk_version = get_option('sdk_version')
 
 
 # Dependencies
@@ -39,15 +41,7 @@ dbm = cc.find_library('dbm')
 ncurses = dependency('ncurses')
 openbsm = cc.find_library('bsm')
 pam = cc.find_library('pam')
-
-# Feature Tests
-if sdk_version.version_compare('<12')
-    add_project_arguments(
-        '-DIOMainPort=IOMasterPort',
-        '-DkIOMainPortDefault=kIOMasterPortDefault',
-        language : 'c'
-    )
-endif
+util = cc.find_library('util')
 
 
 # Generators
@@ -278,14 +272,11 @@ executable(
 
 executable(
     'latency',
-    build_by_default : sdk_version.version_compare('>=12'),
-    dependencies : [ ncurses ],
-    install : sdk_version.version_compare('>=12'),
+    dependencies : [ util, ncurses ],
+    install : true,
     sources : 'latency/latency.c',
 )
-if sdk_version.version_compare('>=12')
-    install_man('latency/latency.1')
-endif
+install_man('latency/latency.1')
 
 executable(
     'login',
@@ -303,27 +294,21 @@ executable(
 
 executable(
     'lskq',
-    build_by_default : sdk_version.version_compare('>=12'),
-    install : sdk_version.version_compare('>=12'),
+    install : true,
     sources : 'lskq/lskq.c',
 )
-if sdk_version.version_compare('>=12')
-    install_man('lskq/lskq.1')
-endif
+install_man('lskq/lskq.1')
 
 executable(
     'lsmp',
-    build_by_default : sdk_version.version_compare('>=12'),
-    install : sdk_version.version_compare('>=12'),
+    install : true,
     sources : [
         'lsmp/lsmp.c',
         'lsmp/port_details.c',
         'lsmp/task_details.c'
     ]
 )
-if sdk_version.version_compare('>=12')
-    install_man('lsmp/lsmp.1')
-endif
+install_man('lsmp/lsmp.1')
 
 executable(
     'ltop',
@@ -469,14 +454,11 @@ install_man('sa/sa.8')
 
 executable(
     'sc_usage',
-    build_by_default : sdk_version.version_compare('>=12'),
-    dependencies : ncurses,
-    install : sdk_version.version_compare('>=12'),
+    dependencies : [ncurses, util],
+    install : true,
     sources : 'sc_usage/sc_usage.c',
 )
-if sdk_version.version_compare('>=12')
-    install_man('sc_usage/sc_usage.1')
-endif
+install_man('sc_usage/sc_usage.1')
 
 executable('shutdown',
     # Requires IOKitUser kext APIs
@@ -599,4 +581,3 @@ executable(
     sources : 'zprint/zprint.c',
 )
 # install_man('zprint/zprint.1')
-
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.options b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.options
deleted file mode 100644
index 8c4ce874c64c..000000000000
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/meson.options
+++ /dev/null
@@ -1 +0,0 @@
-option('sdk_version', type : 'string')
diff --git a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
index 5e2b5ea0f834..a300bd1534ef 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/system_cmds/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   apple-sdk,
-  apple-sdk_12,
+  libutil,
   mkAppleDerivation,
   ncurses,
   openpam,
@@ -13,12 +13,12 @@
 let
   libdispatch = apple-sdk.sourceRelease "libdispatch"; # Has to match the version of the SDK
 
-  Libc = apple-sdk_12.sourceRelease "Libc";
-  libmalloc = apple-sdk_12.sourceRelease "libmalloc";
-  OpenDirectory = apple-sdk_12.sourceRelease "OpenDirectory";
+  Libc = apple-sdk.sourceRelease "Libc";
+  libmalloc = apple-sdk.sourceRelease "libmalloc";
+  OpenDirectory = apple-sdk.sourceRelease "OpenDirectory";
 
-  libplatform = apple-sdk_12.sourceRelease "libplatform";
-  xnu = apple-sdk_12.sourceRelease "xnu";
+  libplatform = apple-sdk.sourceRelease "libplatform";
+  xnu = apple-sdk.sourceRelease "xnu";
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "system_cmds-deps-private-headers";
@@ -43,6 +43,7 @@ let
       install -D -t "$out/include" \
         '${libmalloc}/private/stack_logging.h' \
         '${libplatform}/private/_simple.h' \
+        '${xnu}/libsyscall/wrappers/libproc/libproc_private.h' \
         '${xnu}/libsyscall/wrappers/spawn/spawn_private.h'
       touch "$out/include/btm.h"
 
@@ -71,13 +72,29 @@ let
 
       install -D -t "$out/include/sys" \
         '${xnu}/bsd/sys/csr.h' \
+        '${xnu}/bsd/sys/event_private.h' \
         '${xnu}/bsd/sys/pgo.h' \
+        '${xnu}/bsd/sys/kdebug_private.h' \
         '${xnu}/bsd/sys/kern_memorystatus.h' \
+        '${xnu}/bsd/sys/proc_info_private.h' \
         '${xnu}/bsd/sys/reason.h' \
         '${xnu}/bsd/sys/resource.h' \
+        '${xnu}/bsd/sys/resource_private.h' \
         '${xnu}/bsd/sys/spawn_internal.h' \
         '${xnu}/bsd/sys/stackshot.h'
 
+      cat <<EOF > "$out/include/sys/kdebug.h"
+      #pragma once
+      #include_next <sys/kdebug.h>
+      #include <sys/kdebug_private.h>
+      EOF
+
+      cat <<EOF > "$out/include/sys/proc_info.h"
+      #pragma once
+      #include_next <sys/proc_info.h>
+      #include <sys/proc_info_private.h>
+      EOF
+
       # Older source releases depend on CrashReporterClient.h, but it’s not publicly available.
       touch "$out/include/CrashReporterClient.h"
     '';
@@ -94,6 +111,12 @@ mkAppleDerivation {
 
     # Requires BackgroundTaskManagement.framework headers.
     sed -e '/    if (os_feature_enabled(cronBTMToggle, cronBTMCheck))/,/    }/d' -i atrun/atrun.c
+
+    # Fix format security errors
+    for src in latency/latency.c sc_usage/sc_usage.c; do
+      substituteInPlace $src \
+        --replace-fail 'printw(tbuf)' 'printw("%s", tbuf);'
+    done
   '';
 
   preConfigure = ''
@@ -104,13 +127,12 @@ mkAppleDerivation {
 
   buildInputs = [
     apple-sdk.privateFrameworksHook
+    libutil
     ncurses
     openpam
   ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  mesonFlags = [ (lib.mesonOption "sdk_version" stdenv.hostPlatform.darwinSdkVersion) ];
-
   meta.description = "System commands for Darwin";
 }
