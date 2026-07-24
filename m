From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ols: dev-2026-05 -> dev-2026-06
Date: Fri, 24 Jul 2026 06:38:08 +0000
Message-ID: <545147.patch.1c9ca9386f8f@nixpkgs.nixlore.dev>
In-Reply-To: <545147@nixpkgs.nixlore.dev>
References: <545147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545147/commits/1c9ca9386f8f4af51fe59b33a277f53be46fab94
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ols/package.nix        | 10 ++----
 pkgs/by-name/ol/ols/remove-haiku.patch | 43 --------------------------
 2 files changed, 2 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/by-name/ol/ols/remove-haiku.patch

diff --git a/pkgs/by-name/ol/ols/package.nix b/pkgs/by-name/ol/ols/package.nix
index 5d49f8d82cc3..b9650530bb2f 100644
--- a/pkgs/by-name/ol/ols/package.nix
+++ b/pkgs/by-name/ol/ols/package.nix
@@ -8,21 +8,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ols";
-  version = "dev-2026-05";
+  version = "dev-2026-06";
 
   src = fetchFromGitHub {
     owner = "DanielGavin";
     repo = "ols";
     tag = finalAttrs.version;
-    hash = "sha256-9tQVyauvXGTkKnQUSYKAhjL5ZZbhglqdcxdcs27P2k4=";
+    hash = "sha256-BqLaPVntNzK5N3lffjn4umLhqSM0bOcAVgzk+f13BKM=";
   };
 
-  patches = [
-    # Since Odin removed Haiku support in dev-2026-06 and there is still no update
-    # for ols we're removing the haiku parts so that this builds again
-    ./remove-haiku.patch
-  ];
-
   postPatch = ''
     substituteInPlace build.sh \
       --replace-fail "-microarch:native" ""
diff --git a/pkgs/by-name/ol/ols/remove-haiku.patch b/pkgs/by-name/ol/ols/remove-haiku.patch
deleted file mode 100644
index 96fa461e90de..000000000000
--- a/pkgs/by-name/ol/ols/remove-haiku.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-diff --git a/src/server/build.odin b/src/server/build.odin
-index 1c1f2290..aaf6d2a4 100644
---- a/src/server/build.odin
-+++ b/src/server/build.odin
-@@ -28,7 +28,6 @@ platform_os: map[string]struct{} = {
- 	"openbsd" = {},
- 	"wasi"    = {},
- 	"wasm"    = {},
--	"haiku"   = {},
- 	"netbsd"  = {},
- 	"freebsd" = {},
- }
-@@ -42,7 +41,6 @@ os_enum_to_string: [runtime.Odin_OS_Type]string = {
- 	.WASI         = "wasi",
- 	.JS           = "js",
- 	.Freestanding = "freestanding",
--	.Haiku        = "haiku",
- 	.OpenBSD      = "openbsd",
- 	.NetBSD       = "netbsd",
- 	.Orca         = "orca",
-@@ -69,8 +67,6 @@ os_string_to_enum: map[string]runtime.Odin_OS_Type = {
- 	"freestanding" = .Freestanding,
- 	"Wasm"         = .JS,
- 	"wasm"         = .JS,
--	"Haiku"        = .Haiku,
--	"haiku"        = .Haiku,
- 	"Openbsd"      = .OpenBSD,
- 	"openbsd"      = .OpenBSD,
- 	"OpenBSD"      = .OpenBSD,
-@@ -125,7 +121,12 @@ skip_file :: proc(filename: string) -> bool {
-
- // Finds all packages under the provided path by walking the file system
- // and appends them to the provided dynamic array
--append_packages :: proc(path: string, pkgs: ^[dynamic]string, skip: map[string]struct{}, allocator := context.temp_allocator) {
-+append_packages :: proc(
-+	path: string,
-+	pkgs: ^[dynamic]string,
-+	skip: map[string]struct{},
-+	allocator := context.temp_allocator,
-+) {
- 	w := os.walker_create(path)
- 	defer os.walker_destroy(&w)
- 	for info in os.walker_walk(&w) {
