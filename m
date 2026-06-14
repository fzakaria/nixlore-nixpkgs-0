From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ols: remove haiku support for dev-2026-05
Date: Sun, 14 Jun 2026 07:10:50 +0000
Message-ID: <531578.patch.93d0f36ba0ee@nixpkgs.nixlore.dev>
In-Reply-To: <531578@nixpkgs.nixlore.dev>
References: <531578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531578/commits/93d0f36ba0eec7fd6e15edf95349c76248a8f1a8
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The newer odin compiler dropped haiku support, breaking this version's build.
---
 pkgs/by-name/ol/ols/package.nix        |  6 ++++
 pkgs/by-name/ol/ols/remove-haiku.patch | 43 ++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/ol/ols/remove-haiku.patch

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index 8923a725df90..5d49f8d82cc3 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -17,6 +17,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9tQVyauvXGTkKnQUSYKAhjL5ZZbhglqdcxdcs27P2k4=";
   };
 
+  patches = [
+    # Since Odin removed Haiku support in dev-2026-06 and there is still no update
+    # for ols we're removing the haiku parts so that this builds again
+    ./remove-haiku.patch
+  ];
+
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
diff --git a/pkgs/by-name/ol/ols/remove-haiku.patch b/pkgs/by-name/ol/ols/remove-haiku.patch
new file mode 100644
index 000000000000..96fa461e90de
--- /dev/null
+++ b/pkgs/by-name/ol/ols/remove-haiku.patch
@@ -0,0 +1,43 @@
+diff --git a/src/server/build.odin b/src/server/build.odin
+index 1c1f2290..aaf6d2a4 100644
+--- a/src/server/build.odin
++++ b/src/server/build.odin
+@@ -28,7 +28,6 @@ platform_os: map[string]struct{} = {
+ 	"openbsd" = {},
+ 	"wasi"    = {},
+ 	"wasm"    = {},
+-	"haiku"   = {},
+ 	"netbsd"  = {},
+ 	"freebsd" = {},
+ }
+@@ -42,7 +41,6 @@ os_enum_to_string: [runtime.Odin_OS_Type]string = {
+ 	.WASI         = "wasi",
+ 	.JS           = "js",
+ 	.Freestanding = "freestanding",
+-	.Haiku        = "haiku",
+ 	.OpenBSD      = "openbsd",
+ 	.NetBSD       = "netbsd",
+ 	.Orca         = "orca",
+@@ -69,8 +67,6 @@ os_string_to_enum: map[string]runtime.Odin_OS_Type = {
+ 	"freestanding" = .Freestanding,
+ 	"Wasm"         = .JS,
+ 	"wasm"         = .JS,
+-	"Haiku"        = .Haiku,
+-	"haiku"        = .Haiku,
+ 	"Openbsd"      = .OpenBSD,
+ 	"openbsd"      = .OpenBSD,
+ 	"OpenBSD"      = .OpenBSD,
+@@ -125,7 +121,12 @@ skip_file :: proc(filename: string) -> bool {
+
+ // Finds all packages under the provided path by walking the file system
+ // and appends them to the provided dynamic array
+-append_packages :: proc(path: string, pkgs: ^[dynamic]string, skip: map[string]struct{}, allocator := context.temp_allocator) {
++append_packages :: proc(
++	path: string,
++	pkgs: ^[dynamic]string,
++	skip: map[string]struct{},
++	allocator := context.temp_allocator,
++) {
+ 	w := os.walker_create(path)
+ 	defer os.walker_destroy(&w)
+ 	for info in os.walker_walk(&w) {
