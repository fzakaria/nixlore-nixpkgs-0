From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] libftdi1: 1.5-unstable-2023-12-21 -> 1.6.rc1
Date: Sat, 21 Nov 2026 22:09:31 +0000
Message-ID: <591501.patch.bc96f112e2dd@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/bc96f112e2dd4bbe31a5b6549fb76d73f84d807b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libftdi1/package.nix          | 35 ++++++-------------
 .../by-name/li/libftdi1/swig-4.5-compat.patch | 22 ++++++++++++
 2 files changed, 33 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/li/libftdi1/swig-4.5-compat.patch

diff --git a/pkgs/by-name/li/libftdi1/package.nix b/pkgs/by-name/li/libftdi1/package.nix
index 2cab75c61f9c..f7159bc7f57c 100644
--- a/pkgs/by-name/li/libftdi1/package.nix
+++ b/pkgs/by-name/li/libftdi1/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchgit,
-  fetchpatch,
   cmake,
   pkg-config,
   libusb1,
@@ -21,30 +20,17 @@ let
   inherit (lib) optionals optionalString;
   onOff = a: if a then "ON" else "OFF";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libftdi";
-  version = "1.5-unstable-2023-12-21";
+  version = "1.6rc1";
 
   src = fetchgit {
     url = "git://developer.intra2net.com/libftdi";
-    rev = "de9f01ece34d2fe6e842e0250a38f4b16eda2429";
-    hash = "sha256-U37M5P7itTF1262oW+txbKxcw2lhYHAwy1ML51SDVMs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ivZGnwu5yyrRI20HDOWEMPqD8VtHODt9CeIXLd69pbI=";
   };
 
-  patches = [
-    (fetchpatch {
-      # http://developer.intra2net.com/mailarchive/html/libftdi/2024/msg00024.html
-      # https://bugzilla.redhat.com/show_bug.cgi?id=2319133
-      name = "swig-4.3.0-fix.patch";
-      url = "https://src.fedoraproject.org/rpms/libftdi/raw/9051ea9ea767eced58b69d855a5d700a5d4602cc/f/libftdi-1.5-swig-4.3.patch";
-      hash = "sha256-X5tqiPewnyAyvLzR6s0VbNpZKLd0idtPGU4ro36CZHI=";
-    })
-    (fetchpatch {
-      name = "libftdi-swig45.patch";
-      url = "https://src.fedoraproject.org/rpms/libftdi/raw/7a90b25c6115d7cfdd2ea317d6f3a3c8bcbdf58f/f/libftdi-swig45.patch";
-      hash = "sha256-gtciLyny80IdZ3YsXpkZcbKbs5TEnkXca5/s6E4TRBI=";
-    })
-  ];
+  patches = [ ./swig-4.5-compat.patch ];
 
   strictDeps = true;
 
@@ -70,8 +56,8 @@ stdenv.mkDerivation {
     "-DDOCUMENTATION=${onOff docSupport}"
   ]
   ++ lib.optionals pythonSupport [
-    "-DPYTHON_EXECUTABLE=${python3.pythonOnBuildForHost.interpreter}"
-    "-DPYTHON_LIBRARY=${python3}/lib/libpython${python3.pythonVersion}${stdenv.hostPlatform.extensions.sharedLibrary}"
+    "-DPython3_EXECUTABLE=${python3.pythonOnBuildForHost.interpreter}"
+    "-DPython3_LIBRARY=${python3}/lib/libpython${python3.pythonVersion}${stdenv.hostPlatform.extensions.sharedLibrary}"
   ];
 
   propagatedBuildInputs = [ libusb1 ];
@@ -101,10 +87,11 @@ stdenv.mkDerivation {
     description = "Library to talk to FTDI chips using libusb";
     homepage = "https://www.intra2net.com/en/developer/libftdi/";
     license = with lib.licenses; [
-      lgpl2Only
-      gpl2Only
+      # clarified in 92d657bcb543a9622947d984d4a8e725fb680e8c
+      lgpl2Only # libftdi
+      gpl2Only # ftdi_eeprom
     ];
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ bjornfor ];
   };
-}
+})
diff --git a/pkgs/by-name/li/libftdi1/swig-4.5-compat.patch b/pkgs/by-name/li/libftdi1/swig-4.5-compat.patch
new file mode 100644
index 000000000000..bbae32fd244c
--- /dev/null
+++ b/pkgs/by-name/li/libftdi1/swig-4.5-compat.patch
@@ -0,0 +1,22 @@
+diff --git a/python/ftdi1.i b/python/ftdi1.i
+index fac4d16..31e17c6 100644
+--- a/python/ftdi1.i
++++ b/python/ftdi1.i
+@@ -91,7 +91,7 @@ char * str2charp_size(PyObject* pyObj, int * size)
+ "read_data(context) -> (return_code, buf)"
+ %enddef
+ %feature("autodoc", ftdi_read_data_docstring) ftdi_read_data;
+-%typemap(in,numinputs=1) (unsigned char *buf, int size) %{ $2 = PyInt_AsLong($input);$1 = (unsigned char*)malloc($2*sizeof(char)); %}
++%typemap(in,numinputs=1) (unsigned char *buf, int size) %{ $2 = PyLong_AsLong($input);$1 = (unsigned char*)malloc($2*sizeof(char)); %}
+ %typemap(argout,noblock=1) (unsigned char *buf, int size) {
+         if(result<0)
+                 $2=0;
+@@ -136,7 +136,7 @@ char * str2charp_size(PyObject* pyObj, int * size)
+     int ftdi_get_eeprom_value(struct ftdi_context *ftdi, enum ftdi_eeprom_value value_name, int* value);
+ %clear int* value;
+ 
+-%typemap(in,numinputs=1) (unsigned char *buf, int size) %{ $2 = PyInt_AsLong($input);$1 = (unsigned char*)malloc($2*sizeof(char)); %}
++%typemap(in,numinputs=1) (unsigned char *buf, int size) %{ $2 = PyLong_AsLong($input);$1 = (unsigned char*)malloc($2*sizeof(char)); %}
+ %typemap(argout,noblock=1) (unsigned char *buf, int size) {
+         if(result<0)
+                 $2=0;
