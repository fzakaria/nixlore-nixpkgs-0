From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apptainer: 1.5.5 -> 1.6.0
Date: Fri, 04 Dec 2026 07:19:31 +0000
Message-ID: <597378.patch.ce6e17d648d6@nixpkgs.nixlore.dev>
In-Reply-To: <597378@nixpkgs.nixlore.dev>
References: <597378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597378/commits/ce6e17d648d6d05c13def779072e89e5808916f4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apptainer/apptainer/compare/v1.5.5...v1.6.0

Changelog: https://github.com/apptainer/apptainer/blob/v1.6.0/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../0001-ldCache-patch-for-driverLink.patch   | 84 -------------------
 .../virtualization/singularity/generic.nix    | 16 ++--
 .../virtualization/singularity/packages.nix   |  6 +-
 3 files changed, 12 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch

diff --git a/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch b/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch
deleted file mode 100644
index c931894bc21f..000000000000
--- a/pkgs/applications/virtualization/singularity/apptainer/0001-ldCache-patch-for-driverLink.patch
+++ /dev/null
@@ -1,84 +0,0 @@
-From 783ec26c0d83013baf04579a6a415d7f8776ac93 Mon Sep 17 00:00:00 2001
-From: Someone Serge <sergei.kozlukov@aalto.fi>
-Date: Sun, 7 Jan 2024 11:48:24 +0000
-Subject: [PATCH] ldCache(): patch for @driverLink@
-
----
- internal/pkg/util/paths/resolve.go | 41 +++++++++++++++++++++++++++---
- 1 file changed, 38 insertions(+), 3 deletions(-)
-
-diff --git a/internal/pkg/util/paths/resolve.go b/internal/pkg/util/paths/resolve.go
-index db45d9db1..9d0110b6b 100644
---- a/internal/pkg/util/paths/resolve.go
-+++ b/internal/pkg/util/paths/resolve.go
-@@ -14,6 +14,7 @@ import (
- 	"fmt"
- 	"os"
- 	"os/exec"
-+	"path"
- 	"path/filepath"
- 	"regexp"
- 	"strings"
-@@ -154,14 +155,49 @@ func Resolve(fileList []string) ([]string, []string, error) {
- // lists three variants of libEGL.so.1 that are in different locations, we only
- // report the first, highest priority, variant.
- func ldCache() (map[string]string, error) {
-+    driverDirs := strings.Split("@driverLink@/lib", ":")
-+    if machine, err := elfMachine(); err == nil && machine == elf.EM_386 {
-+        driverDirs = strings.Split("@driverLink@-32/lib", ":")
-+    }
-+
-+    soPattern, err := regexp.Compile(`[^\s]+\.so(\.\d+(\.\d+(\.\d+)?)?)?$`)
-+    if err != nil {
-+		return nil, fmt.Errorf("could not compile ldconfig regexp: %v", err)
-+    }
-+
-+	ldCache := make(map[string]string)
-+    for _, dirPath := range driverDirs {
-+        dir, err := os.Open(dirPath)
-+        if err != nil {
-+            /* Maybe we're not running under NixOS */
-+            continue
-+        }
-+        files, err := dir.ReadDir(-1)
-+        if err != nil {
-+            continue
-+        }
-+        for _, f := range files {
-+            if !soPattern.MatchString(f.Name()) {
-+                continue
-+            }
-+            libName := f.Name()
-+            libPath := path.Join(dirPath, f.Name())
-+			if _, ok := ldCache[libName]; !ok {
-+				ldCache[libName] = libPath
-+			}
-+        }
-+    }
-+
- 	// walk through the ldconfig output and add entries which contain the filenames
- 	// returned by nvidia-container-cli OR the nvliblist.conf file contents
- 	ldconfig, err := bin.FindBin("ldconfig")
--	if err != nil {
-+	if err != nil && len(ldCache) == 0 {
-+        // Note that missing ldconfig is only an "error" as long
-+        // as there's no driverLink
- 		return nil, err
- 	}
- 	out, err := exec.Command(ldconfig, "-p").Output()
--	if err != nil {
-+	if err != nil && len(ldCache) == 0 {
- 		return nil, fmt.Errorf("could not execute ldconfig: %v", err)
- 	}
- 
-@@ -173,7 +209,6 @@ func ldCache() (map[string]string, error) {
- 	}
- 
- 	// store library name with associated path
--	ldCache := make(map[string]string)
- 	for _, match := range r.FindAllSubmatch(out, -1) {
- 		if match != nil {
- 			// libName is the "libnvidia-ml.so.1" (from the above example)
--- 
-2.42.0
-
diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
index f54947a7fb78..3319a358a8cc 100644
--- a/pkgs/applications/virtualization/singularity/generic.nix
+++ b/pkgs/applications/virtualization/singularity/generic.nix
@@ -16,7 +16,6 @@
   lib,
   buildGoModule,
   runCommandLocal,
-  replaceVars,
   # Native build inputs
   addDriverRunpath,
   makeWrapper,
@@ -95,12 +94,6 @@ in
 (buildGoModule {
   inherit pname version src;
 
-  patches = lib.optionals (projectName == "apptainer") [
-    (replaceVars ./apptainer/0001-ldCache-patch-for-driverLink.patch {
-      inherit (addDriverRunpath) driverLink;
-    })
-  ];
-
   # Override vendorHash with the output got from
   # nix-prefetch -E "{ sha256 }: ((import ./. { }).apptainer.override { vendorHash = sha256; }).goModules"
   # or with `null` when using vendored source tarball.
@@ -190,6 +183,15 @@ in
 
     # Patch shebangs for script run during build
     patchShebangs --build "$configureScript" makeit e2e scripts mlocal/scripts
+  ''
+  # Search the NixOS GPU driver libraries by default (`gpu library path` directive of apptainer.conf)
+  + lib.optionalString (projectName == "apptainer") ''
+    substituteInPlace pkg/util/apptainerconf/config.go \
+      --replace-fail \
+        'GpuLibraryPath            []string `directive:"gpu library path"`' \
+        'GpuLibraryPath            []string `default:"${addDriverRunpath.driverLink}/lib,${addDriverRunpath.driverLink}-32/lib" directive:"gpu library path"`'
+  ''
+  + ''
 
     # Patching the hard-coded defaultPath by prefixing the packages in defaultPathInputs
     ${lib.concatMapAttrsStringSep "\n" (fileName: originalDefaultPaths: ''
diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
index 8ba42d9c1b5b..44473d8004c7 100644
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ b/pkgs/applications/virtualization/singularity/packages.nix
@@ -9,19 +9,19 @@ let
     callPackage
       (import ./generic.nix rec {
         pname = "apptainer";
-        version = "1.5.5";
+        version = "1.6.0";
         projectName = "apptainer";
 
         src = fetchFromGitHub {
           owner = "apptainer";
           repo = "apptainer";
           tag = "v${version}";
-          hash = "sha256-oV1LzCBYbMFbKGhli6eCbpMoyB1KeccnaEi+xHJ431g=";
+          hash = "sha256-7Z4ihp55Vw8vAa/YONM2LRxZerAf2RJluIG9gZ06u2U=";
         };
 
         # Override vendorHash with overrideAttrs.
         # See https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-vendorHash
-        vendorHash = "sha256-k0HhLDImOs+nDn7B3VfxORnWRxTRlefi01YQiaNASeY=";
+        vendorHash = "sha256-tnesOGZDbPumDshMQ6bPoVBH5BJ0iWAYOKNHqSST1hk=";
 
         extraDescription = " (previously known as Singularity)";
         extraMeta.homepage = "https://apptainer.org";
