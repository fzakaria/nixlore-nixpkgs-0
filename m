From: =?utf-8?q?Rafael_Fern=C3=A1ndez_L=C3=B3pez?= <ereslibre@ereslibre.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvidia-container-toolkit: 1.18.2 -> 1.19.0
Date: Thu, 12 Mar 2026 16:33:47 +0000
Message-ID: <499306.patch.ff84f6e500ce@nixpkgs.nixlore.dev>
In-Reply-To: <499306@nixpkgs.nixlore.dev>
References: <499306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499306/commits/ff84f6e500ceb39876fee96962ae4e199762ffc5
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Add-dlopen-discoverer.patch          | 90 -------------------
 .../nv/nvidia-container-toolkit/package.nix   | 12 +--
 2 files changed, 3 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/by-name/nv/nvidia-container-toolkit/0001-Add-dlopen-discoverer.patch

diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/0001-Add-dlopen-discoverer.patch b/pkgs/by-name/nv/nvidia-container-toolkit/0001-Add-dlopen-discoverer.patch
deleted file mode 100644
index ddc7d34ac7c1..000000000000
--- a/pkgs/by-name/nv/nvidia-container-toolkit/0001-Add-dlopen-discoverer.patch
+++ /dev/null
@@ -1,90 +0,0 @@
-From e4449f06a8989ff22947309151855b388c311aed Mon Sep 17 00:00:00 2001
-From: Jared Baur <jaredbaur@fastmail.com>
-Date: Mon, 22 Jan 2024 20:42:48 -0800
-Subject: [PATCH] Add dlopen discoverer
-
----
- internal/lookup/dlopen.go  | 57 ++++++++++++++++++++++++++++++++++++++
- internal/lookup/library.go |  3 ++
- 2 files changed, 60 insertions(+)
- create mode 100644 internal/lookup/dlopen.go
-
-diff --git a/internal/lookup/dlopen.go b/internal/lookup/dlopen.go
-new file mode 100644
-index 00000000..7cd84522
---- /dev/null
-+++ b/internal/lookup/dlopen.go
-@@ -0,0 +1,57 @@
-+package lookup
-+
-+// #cgo LDFLAGS: -ldl
-+// #define _GNU_SOURCE
-+// #include <dlfcn.h>
-+// #include <stdlib.h>
-+import "C"
-+
-+import (
-+	"fmt"
-+	"path/filepath"
-+	"unsafe"
-+)
-+
-+// dlopenLocator can be used to locate libraries given a system's dynamic
-+// linker.
-+type dlopenLocator struct {
-+	file
-+}
-+
-+// NewDlopenLocator creats a locator that can be used for locating libraries
-+// through the dlopen mechanism.
-+func NewDlopenLocator(opts ...Option) Locator {
-+	f := newFileLocator(opts...)
-+	d := dlopenLocator{file: *f}
-+	return &d
-+}
-+
-+// Locate finds the specified pattern if the systems' dynamic linker can find
-+// it via dlopen. Note that patterns with wildcard patterns will likely not be
-+// found as it is uncommon for libraries to have wildcard patterns in their
-+// file name.
-+func (d dlopenLocator) Locate(pattern string) ([]string, error) {
-+	libname := C.CString(pattern)
-+	defer C.free(unsafe.Pointer(libname))
-+
-+	d.logger.Debugf("Calling dlopen for %s", pattern)
-+
-+	handle := C.dlopen(libname, C.RTLD_LAZY)
-+	if handle == nil {
-+		return nil, fmt.Errorf("dlopen %s failed", pattern)
-+	}
-+	defer C.dlclose(handle)
-+
-+	libParentPath := C.CString("")
-+
-+	d.logger.Debugf("Calling dlinfo on handle for %s", pattern)
-+	ret := C.dlinfo(handle, C.RTLD_DI_ORIGIN, unsafe.Pointer(libParentPath))
-+	if ret == -1 {
-+		return nil, fmt.Errorf("dlinfo on handle for %s failed", pattern)
-+	}
-+
-+	libAbsolutePath := filepath.Join(C.GoString(libParentPath), pattern)
-+	d.logger.Debugf("Found library for %s at %s", pattern, libAbsolutePath)
-+
-+	return []string{libAbsolutePath}, nil
-+}
-diff --git a/internal/lookup/library.go b/internal/lookup/library.go
-index 7f5cf7c8..916edde2 100644
---- a/internal/lookup/library.go
-+++ b/internal/lookup/library.go
-@@ -61,7 +61,10 @@ func NewLibraryLocator(opts ...Option) Locator {
- 	// We construct a symlink locator for expected library locations.
- 	symlinkLocator := NewSymlinkLocator(opts...)
- 
-+	dlopenLocator := NewDlopenLocator(opts...)
-+
- 	l := First(
-+		dlopenLocator,
- 		symlinkLocator,
- 		newLdcacheLocator(opts...),
- 	)
---
diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
index 395084b81afa..4a8818446e6a 100644
--- a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
+++ b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
@@ -13,13 +13,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "nvidia-container-toolkit";
-  version = "1.18.2";
+  version = "1.19.0";
 
   src = fetchFromGitHub {
     owner = "NVIDIA";
     repo = "nvidia-container-toolkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OMM7IQ65jPr9I5YUwVR3SXbuARnLjS2GSVq2j4J8uFY=";
+    hash = "sha256-IvjQAYLslNF+tDXnFaoGLISYDq9ieT/W4MVlEWnC8XQ=";
 
   };
 
@@ -30,14 +30,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = null;
 
-  patches = [
-    # This patch causes library lookups to first attempt loading via dlopen
-    # before falling back to the regular symlink location and ldcache location.
-    ./0001-Add-dlopen-discoverer.patch
-  ];
-
   postPatch = ''
-    substituteInPlace internal/config/config.go \
+    substituteInPlace api/config/v1/config.go \
       --replace-fail '/usr/bin/nvidia-container-runtime-hook' "$tools/bin/nvidia-container-runtime-hook" \
       --replace-fail '/sbin/ldconfig' '${lib.getBin glibc}/sbin/ldconfig'
 
