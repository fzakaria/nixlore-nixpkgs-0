From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] jack2: enable MinGW builds
Date: Sat, 03 Jan 2026 16:07:37 +0000
Message-ID: <476638.patch.1939036e6a2c@nixpkgs.nixlore.dev>
In-Reply-To: <476638@nixpkgs.nixlore.dev>
References: <476638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476638/commits/1939036e6a2c114e13ec7de6cab854040e5f895d
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MSYS2 ships mingw-w64-jack2 and uses a small patch stack plus extra deps (notably libsystre for a POSIX regex API).

- Enable Windows platforms
- Add the MSYS2 MinGW patch stack
- Add MinGW deps to match MSYS2 more closely (libsystre, portaudio, db, readline, libopus, libsndfile)
- Use winpthreads on MinGW and link with -lpthread

Reference: MSYS2 mingw-w64-jack2 packaging.
---
 ...-wscript-remove-hardcoded-includedir.patch | 12 ++++
 .../mingw/0002-fix-format-security.patch      |  9 +++
 .../mingw/0003-relocate-plugins-libdir.patch  | 27 +++++++++
 .../mingw/0004-relocate-jackd-path.patch      | 23 ++++++++
 .../ja/jack2/mingw/0005-fix-new-python.patch  | 21 +++++++
 .../jack2/mingw/0006-missing-dllexport.patch  | 30 ++++++++++
 ...0007-unknown-autoimport-option-clang.patch | 30 ++++++++++
 pkgs/by-name/ja/jack2/package.nix             | 58 +++++++++++++++----
 8 files changed, 199 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ja/jack2/mingw/0001-wscript-remove-hardcoded-includedir.patch
 create mode 100644 pkgs/by-name/ja/jack2/mingw/0002-fix-format-security.patch
 create mode 100644 pkgs/by-name/ja/jack2/mingw/0003-relocate-plugins-libdir.patch
 create mode 100644 pkgs/by-name/ja/jack2/mingw/0004-relocate-jackd-path.patch
 create mode 100644 pkgs/by-name/ja/jack2/mingw/0005-fix-new-python.patch
 create mode 100644 pkgs/by-name/ja/jack2/mingw/0006-missing-dllexport.patch
 create mode 100644 pkgs/by-name/ja/jack2/mingw/0007-unknown-autoimport-option-clang.patch

diff --git a/pkgs/by-name/ja/jack2/mingw/0001-wscript-remove-hardcoded-includedir.patch b/pkgs/by-name/ja/jack2/mingw/0001-wscript-remove-hardcoded-includedir.patch
new file mode 100644
index 000000000000..7a1ca200a40c
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/mingw/0001-wscript-remove-hardcoded-includedir.patch
@@ -0,0 +1,12 @@
+--- a/wscript
++++ b/wscript
+@@ -224,7 +224,7 @@ def configure(conf):
+         conf.env.append_unique('CCDEFINES', '_POSIX')
+         conf.env.append_unique('CXXDEFINES', '_POSIX')
+         if Options.options.platform in ('msys', 'win32'):
+-            conf.env.append_value('INCLUDES', ['/mingw64/include'])
++            #conf.env.append_value('INCLUDES', ['/mingw64/include'])
+             conf.check(
+                 header_name='pa_asio.h',
+                 msg='Checking for PortAudio ASIO support',
+
diff --git a/pkgs/by-name/ja/jack2/mingw/0002-fix-format-security.patch b/pkgs/by-name/ja/jack2/mingw/0002-fix-format-security.patch
new file mode 100644
index 000000000000..2962a5c6ad66
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/mingw/0002-fix-format-security.patch
@@ -0,0 +1,9 @@
+--- a/windows/JackWinNamedPipeServerChannel.cpp
++++ b/windows/JackWinNamedPipeServerChannel.cpp
+@@ -1,7 +1,7 @@
+ int JackWinNamedPipeServerChannel::Open(const char* server_name, JackServer* server)
+ {
+     jack_log("JackWinNamedPipeServerChannel::Open");
+-    snprintf(fServerName, sizeof(fServerName), server_name);
++    snprintf(fServerName, sizeof(fServerName), "%s", server_name);
+ 
diff --git a/pkgs/by-name/ja/jack2/mingw/0003-relocate-plugins-libdir.patch b/pkgs/by-name/ja/jack2/mingw/0003-relocate-plugins-libdir.patch
new file mode 100644
index 000000000000..ea8319eabfca
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/mingw/0003-relocate-plugins-libdir.patch
@@ -0,0 +1,27 @@
+--- a/common/JackDriverLoader.cpp
++++ b/common/JackDriverLoader.cpp
+@@ -49,13 +49,17 @@ static wchar_t* locate_dll_driver_dir()
+     // For WIN32 ADDON_DIR is defined in JackConstants.h as relative path
+     wchar_t driver_dir_storage[512];
+     if (3 < GetModuleFileNameW(libjack_handle, driver_dir_storage, 512)) {
+-        wchar_t *p = wcsrchr(driver_dir_storage, L'\\');
+-        if (p && (p != driver_dir_storage)) {
+-            *p = 0;
+-        }   
+-        jack_info("Drivers/internals found in : %S", driver_dir_storage);
+-        wcscat(driver_dir_storage, L"\\");
++        wchar_t *bindir = wcsrchr(driver_dir_storage, L'\\');
++        if (bindir && (bindir != driver_dir_storage)) {
++            *bindir = L'\0';
++        }
++        wchar_t *prefix = wcsrchr(driver_dir_storage, L'\\');
++        if (prefix && (prefix != driver_dir_storage)) {
++            *prefix = L'\0';
++        }
++        wcscat(driver_dir_storage, L"\\lib\\");
+         wcscat(driver_dir_storage, ADDON_DIRW);
++        jack_info("Drivers/internals found in : %S", driver_dir_storage);
+         return wcsdup(driver_dir_storage);
+     } else {
+         jack_error("Cannot get JACK dll directory : %d", GetLastError());
+
diff --git a/pkgs/by-name/ja/jack2/mingw/0004-relocate-jackd-path.patch b/pkgs/by-name/ja/jack2/mingw/0004-relocate-jackd-path.patch
new file mode 100644
index 000000000000..ca2c10e1156d
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/mingw/0004-relocate-jackd-path.patch
@@ -0,0 +1,23 @@
+--- a/windows/JackWinServerLaunch.cpp
++++ b/windows/JackWinServerLaunch.cpp
+@@ -154,7 +154,18 @@ static int start_server_aux(const char* server_name)
+ 	}
+ 
+     if (!good) {
+-		strcpy(buffer, JACK_LOCATION "/jackd.exe");
++        HMODULE libjack_handle = NULL;
++        GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS | GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
++                           reinterpret_cast<LPCSTR>(start_server_aux), &libjack_handle);
++        if (3 < GetModuleFileNameA(libjack_handle, buffer, MAX_PATH)) {
++            char *bindir = strrchr(buffer, '\\');
++            if (bindir && (bindir != buffer)) {
++                *bindir = '\0';
++            }
++            strcat(buffer, "\\jackd.exe");
++        }
++        else
++            strcpy(buffer, "jackd.exe");
+ 		command = (char*)malloc((strlen(buffer))+1);
+ 		strcpy(command, buffer);
+         strncpy(arguments, "jackd.exe -S -d " JACK_DEFAULT_DRIVER, 255);
+
diff --git a/pkgs/by-name/ja/jack2/mingw/0005-fix-new-python.patch b/pkgs/by-name/ja/jack2/mingw/0005-fix-new-python.patch
new file mode 100644
index 000000000000..bf8f6fabf0ac
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/mingw/0005-fix-new-python.patch
@@ -0,0 +1,21 @@
+--- jack2-1.9.22/waflib/Context.py.orig	2023-02-02 12:04:10.000000000 +0100
++++ jack2-1.9.22/waflib/Context.py	2025-07-18 11:14:00.319286900 +0200
+@@ -6,7 +6,7 @@
+ Classes and functions enabling the command system
+ """
+ 
+-import os, re, imp, sys
++import os, re, types, sys
+ from waflib import Utils, Errors, Logs
+ import waflib.Node
+ 
+@@ -660,7 +660,7 @@
+ 	except KeyError:
+ 		pass
+ 
+-	module = imp.new_module(WSCRIPT_FILE)
++	module = types.ModuleType(name=WSCRIPT_FILE)
+ 	try:
+ 		code = Utils.readf(path, m='r', encoding=encoding)
+ 	except EnvironmentError:
+
diff --git a/pkgs/by-name/ja/jack2/mingw/0006-missing-dllexport.patch b/pkgs/by-name/ja/jack2/mingw/0006-missing-dllexport.patch
new file mode 100644
index 000000000000..8f02518bdbd7
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/mingw/0006-missing-dllexport.patch
@@ -0,0 +1,30 @@
+--- a/common/jack/uuid.h
++++ b/common/jack/uuid.h
+@@ -30,17 +30,17 @@
+ #define JACK_UUID_STRING_SIZE (JACK_UUID_SIZE+1) /* includes trailing null */
+ #define JACK_UUID_EMPTY_INITIALIZER 0
+ 
+-extern jack_uuid_t jack_client_uuid_generate ();
+-extern jack_uuid_t jack_port_uuid_generate (uint32_t port_id);
++JACK_LIB_EXPORT extern jack_uuid_t jack_client_uuid_generate ();
++JACK_LIB_EXPORT extern jack_uuid_t jack_port_uuid_generate (uint32_t port_id);
+ 
+-extern uint32_t jack_uuid_to_index (jack_uuid_t);
++JACK_LIB_EXPORT extern uint32_t jack_uuid_to_index (jack_uuid_t);
+ 
+-extern int  jack_uuid_compare (jack_uuid_t, jack_uuid_t);
+-extern void jack_uuid_copy (jack_uuid_t* dst, jack_uuid_t src);
+-extern void jack_uuid_clear (jack_uuid_t*);
+-extern int  jack_uuid_parse (const char *buf, jack_uuid_t*);
+-extern void jack_uuid_unparse (jack_uuid_t, char buf[JACK_UUID_STRING_SIZE]);
+-extern int  jack_uuid_empty (jack_uuid_t);
++JACK_LIB_EXPORT extern int  jack_uuid_compare (jack_uuid_t, jack_uuid_t);
++JACK_LIB_EXPORT extern void jack_uuid_copy (jack_uuid_t* dst, jack_uuid_t src);
++JACK_LIB_EXPORT extern void jack_uuid_clear (jack_uuid_t*);
++JACK_LIB_EXPORT extern int  jack_uuid_parse (const char *buf, jack_uuid_t*);
++JACK_LIB_EXPORT extern void jack_uuid_unparse (jack_uuid_t, char buf[JACK_UUID_STRING_SIZE]);
++JACK_LIB_EXPORT extern int  jack_uuid_empty (jack_uuid_t);
+ 
+ #ifdef __cplusplus
+ } /* namespace */
+
diff --git a/pkgs/by-name/ja/jack2/mingw/0007-unknown-autoimport-option-clang.patch b/pkgs/by-name/ja/jack2/mingw/0007-unknown-autoimport-option-clang.patch
new file mode 100644
index 000000000000..39791d84a829
--- /dev/null
+++ b/pkgs/by-name/ja/jack2/mingw/0007-unknown-autoimport-option-clang.patch
@@ -0,0 +1,30 @@
+--- a/common/wscript
++++ b/common/wscript
+@@ -178,7 +178,7 @@
+         clientlib.env['implib_PATTERN'] = 'lib%s.dll.a'
+         if staticbuild:
+             clientlib.env['SHLIB_MARKER'] = ''
+-        clientlib.env.append_value('LINKFLAGS', ['-static-libstdc++', '--disable-auto-import'])
++        #clientlib.env.append_value('LINKFLAGS', ['-static-libstdc++', '--disable-auto-import'])
+         clientlib.env.append_value('LINKFLAGS', ['-Wl,--output-def,lib%s.def' % clientlib.target])
+         bld.install_files(clientlib.install_path, [os.path.join(buildbindir, 'lib%s.def' % clientlib.target)])
+ 
+@@ -262,7 +262,7 @@
+         serverlib.env['implib_PATTERN'] = 'lib%s.dll.a'
+         if staticbuild:
+             serverlib.env['SHLIB_MARKER'] = ''
+-        serverlib.env.append_value('LINKFLAGS', ['-static-libstdc++', '--disable-auto-import'])
++        #serverlib.env.append_value('LINKFLAGS', ['-static-libstdc++', '--disable-auto-import'])
+         serverlib.env.append_value('LINKFLAGS', ['-Wl,--output-def,lib%s.def' % serverlib.target])
+         bld.install_files(serverlib.install_path, [os.path.join(buildbindir, 'lib%s.def' % serverlib.target)])
+     serverlib.source = [] + common_libsources
+@@ -378,7 +378,7 @@
+             netlib.env['implib_PATTERN'] = 'lib%s.dll.a'
+             if staticbuild:
+                 netlib.env['SHLIB_MARKER'] = ''
+-            netlib.env.append_value('LINKFLAGS', ['-static-libstdc++', '--disable-auto-import'])
++            #netlib.env.append_value('LINKFLAGS', ['-static-libstdc++', '--disable-auto-import'])
+             netlib.env.append_value('LINKFLAGS', ['-Wl,--output-def,lib%s.def' % netlib.target])
+             bld.install_files(netlib.install_path, [os.path.join(buildbindir, 'lib%s.def' % netlib.target)])
+         elif not bld.env['IS_MACOSX']:
+
diff --git a/pkgs/by-name/ja/jack2/package.nix b/pkgs/by-name/ja/jack2/package.nix
index 5ff5b4b47661..3a1345616c8b 100644
--- a/pkgs/by-name/ja/jack2/package.nix
+++ b/pkgs/by-name/ja/jack2/package.nix
@@ -2,12 +2,18 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   pkg-config,
   python3Packages,
   makeWrapper,
+  db,
+  readline,
+  libopus,
+  libsndfile,
   libsamplerate,
+  portaudio,
   wafHook,
+  libsystre,
+  windows,
   # Darwin Dependencies
   aften,
 
@@ -66,6 +72,22 @@ stdenv.mkDerivation (finalAttrs: {
     optLibffado
     optAlsaLib
   ]
+  ++ lib.optionals stdenv.hostPlatform.isMinGW [
+    # MSYS2's mingw-w64-jack2 depends on mingw-w64-portaudio.
+    portaudio
+    # MSYS2's mingw-w64-jack2 depends on mingw-w64-libsystre (POSIX regex API wrapper).
+    libsystre
+    # MSYS2's mingw-w64-jack2 depends on mingw-w64-db for JACK metadata support.
+    db
+    # MSYS2's mingw-w64-jack2 depends on mingw-w64-readline (used by tooling / interactive UX).
+    readline
+    # MSYS2's mingw-w64-jack2 depends on mingw-w64-opus (NetJACK Opus encoding support).
+    libopus
+    # MSYS2's mingw-w64-jack2 depends on mingw-w64-libsndfile (optional tooling / file I/O paths).
+    libsndfile
+    # Some parts of jack2 link against pthreads on MinGW; provide -lpthread and pthread.h.
+    windows.pthreads
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     aften
   ]
@@ -73,14 +95,18 @@ stdenv.mkDerivation (finalAttrs: {
     freebsd.libsysinfo
   ];
 
-  patches = [
-    (fetchpatch2 {
-      # Python 3.12 support
-      name = "jack2-waf2.0.26.patch";
-      url = "https://github.com/jackaudio/jack2/commit/250420381b1a6974798939ad7104ab1a4b9a9994.patch";
-      hash = "sha256-M/H72lLTeddefqth4BSkEfySZRYMIzLErb7nIgVN0u8=";
-    })
-  ];
+  patches =
+    # waf upstream uses the removed `imp` module; fix for Python 3.13+.
+    # This is not MinGW-specific; apply unconditionally.
+    [ ./mingw/0005-fix-new-python.patch ]
+    ++ lib.optionals stdenv.hostPlatform.isMinGW [
+      ./mingw/0001-wscript-remove-hardcoded-includedir.patch
+      ./mingw/0002-fix-format-security.patch
+      ./mingw/0003-relocate-plugins-libdir.patch
+      ./mingw/0004-relocate-jackd-path.patch
+      ./mingw/0006-missing-dllexport.patch
+      ./mingw/0007-unknown-autoimport-option-clang.patch
+    ];
 
   postPatch = ''
     patchShebangs --build svnversion_regenerate.sh
@@ -95,7 +121,16 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (optAlsaLib != null) "--alsa"
   ++ lib.optional (
     stdenv.hostPlatform != stdenv.buildPlatform
-  ) "--platform=${stdenv.hostPlatform.parsed.kernel.name}";
+  ) "--platform=${
+    # MSYS2 uses --platform=win32 for mingw-w64.
+    if stdenv.hostPlatform.isMinGW then "win32" else stdenv.hostPlatform.parsed.kernel.name
+  }";
+
+  env = {
+    # MSYS2 sets WAF_NO_PREFORK=1 for reproducible builds; keep the same behavior.
+    WAF_NO_PREFORK = lib.optionalString stdenv.hostPlatform.isMinGW "1";
+    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isMinGW "-lpthread";
+  };
 
   postInstall = (
     if libOnly then
@@ -121,7 +156,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://jackaudio.org";
     license = lib.licenses.gpl2Plus;
     pkgConfigModules = [ "jack" ];
-    platforms = lib.platforms.unix;
+    # MSYS2 provides a mingw-w64-jack2 package.
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = [ ];
   };
 })
