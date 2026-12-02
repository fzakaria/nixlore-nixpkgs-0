From: "Zirconium419122" <rasmus@liaskar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openfoam-unwrapped: fix build on case-insensitive Darwin
Date: Wed, 02 Dec 2026 08:16:15 +0000
Message-ID: <596478.patch.0e41a011c80f@nixpkgs.nixlore.dev>
In-Reply-To: <596478@nixpkgs.nixlore.dev>
References: <596478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596478/commits/0e41a011c80f1b6f9e0bf80808017d989493a562
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin-addr2line-target.patch             |  22 +++
 .../darwin-include-paths.patch                |  46 +++++
 .../by-name/op/openfoam-unwrapped/package.nix |  40 ++++-
 .../op/openfoam-unwrapped/unpack-darwin.py    | 160 ++++++++++++++++++
 4 files changed, 265 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/op/openfoam-unwrapped/darwin-addr2line-target.patch
 create mode 100644 pkgs/by-name/op/openfoam-unwrapped/darwin-include-paths.patch
 create mode 100644 pkgs/by-name/op/openfoam-unwrapped/unpack-darwin.py

diff --git a/pkgs/by-name/op/openfoam-unwrapped/darwin-addr2line-target.patch b/pkgs/by-name/op/openfoam-unwrapped/darwin-addr2line-target.patch
new file mode 100644
index 000000000000..26b5c5dc3ea1
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-unwrapped/darwin-addr2line-target.patch
@@ -0,0 +1,22 @@
+diff --git a/applications/utilities/miscellaneous/OSspecific/Allwmake b/applications/utilities/miscellaneous/OSspecific/Allwmake
+--- a/applications/utilities/miscellaneous/OSspecific/Allwmake
++++ b/applications/utilities/miscellaneous/OSspecific/Allwmake
+@@ -1,13 +1,14 @@
+ #!/bin/sh
+ cd "${0%/*}" || exit                        # Run from this directory
++. ${WM_PROJECT_DIR:?}/wmake/scripts/AllwmakeParseArguments
+ . ${WM_PROJECT_DIR:?}/wmake/scripts/sysFunctions
+-
++
+ #------------------------------------------------------------------------------
+-
++
+ if isDarwin
+ then
+     echo "==> Darwin-specific utilities"
+-    wmake addr2line
++    wmake "$targetType" addr2line
+ fi
+-
++
+ #------------------------------------------------------------------------------
diff --git a/pkgs/by-name/op/openfoam-unwrapped/darwin-include-paths.patch b/pkgs/by-name/op/openfoam-unwrapped/darwin-include-paths.patch
new file mode 100644
index 000000000000..380aefa6472d
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-unwrapped/darwin-include-paths.patch
@@ -0,0 +1,46 @@
+diff --git a/wmake/rules/darwin64Clang/general b/wmake/rules/darwin64Clang/general
+--- a/wmake/rules/darwin64Clang/general
++++ b/wmake/rules/darwin64Clang/general
+@@ -3,6 +3,14 @@ CPP        = cpp -traditional-cpp $(GFLAGS)
+ include $(GENERAL_RULES)/standard
+ ## include $(GENERAL_RULES)/Clang/openmp
+-
++
++# Keep project include directories in their original order and make them
++# quote-only so OpenFOAM headers cannot shadow system headers.
++# wmkdepend still consumes the original -I options.
++darwin-include = $(if $(filter $(WM_PROJECT_DIR) $(WM_PROJECT_DIR)/% %/lnInclude,$(abspath $(1))),-iquote$(1),-I$(1))
++
++DARWIN_COMPILER_INCLUDES = -iquote. $(foreach flag,$(filter-out -iquote.,$(LIB_HEADER_DIRS)),\
++    $(if $(filter -I%,$(flag)),$(call darwin-include,$(patsubst -I%,%,$(flag))),$(flag)))
++
+ # Darwin-specific
+ # ----
+ COMP_OPENMP = -Xpreprocessor -fopenmp
+diff --git a/wmake/rules/darwin64Clang/c b/wmake/rules/darwin64Clang/c
+--- a/wmake/rules/darwin64Clang/c
++++ b/wmake/rules/darwin64Clang/c
+@@ -14,8 +14,8 @@ endif
+ cFLAGS      = \
+     $(cARCH) $(GFLAGS) $(cWARN) $(cOPT) $(cDBUG) \
+-    $(FOAM_EXTRA_CFLAGS) $(LIB_HEADER_DIRS) -fPIC
+-
++    $(FOAM_EXTRA_CFLAGS) $(DARWIN_COMPILER_INCLUDES) -fPIC
++
+ ctoo        = $(WM_SCHEDULER) $(cc) $(cFLAGS) -c $< -o $@
+-
++
+ # MacOS linking
+ include $(ARCHITECTURE_RULES)/link-c
+diff --git a/wmake/rules/darwin64Clang/c++ b/wmake/rules/darwin64Clang/c++
+--- a/wmake/rules/darwin64Clang/c++
++++ b/wmake/rules/darwin64Clang/c++
+@@ -14,6 +14,6 @@ endif
+ c++FLAGS    = \
+     $(c++ARCH) $(GFLAGS) $(c++WARN) $(c++OPT) $(c++DBUG) $(ptFLAGS) \
+-    $(FOAM_EXTRA_CXXFLAGS) $(LIB_HEADER_DIRS) -fPIC
+-
++    $(FOAM_EXTRA_CXXFLAGS) $(DARWIN_COMPILER_INCLUDES) -fPIC
++
+ Ctoo        = $(WM_SCHEDULER) $(CC) $(c++FLAGS) -c $< -o $@
+ cctoo       = $(Ctoo)
diff --git a/pkgs/by-name/op/openfoam-unwrapped/package.nix b/pkgs/by-name/op/openfoam-unwrapped/package.nix
index 047c3c0f96e8..59e8b143d187 100644
--- a/pkgs/by-name/op/openfoam-unwrapped/package.nix
+++ b/pkgs/by-name/op/openfoam-unwrapped/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchurl,
   cmake,
   cgal_5,
   zlib,
@@ -11,6 +12,7 @@
   fftw,
   flex,
   openmpi,
+  python3,
   scotch,
   symlinkJoin,
 }:
@@ -19,11 +21,12 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "openfoam-unwrapped";
   version = "2512";
 
-  src = fetchFromGitLab {
+  src = (fetchFromGitLab.override { fetchzip = fetchurl; }) {
     owner = "OpenFOAM/core";
     repo = "openfoam";
     tag = "OpenFOAM-v${finalAttrs.version}";
-    hash = "sha256-uaXA0sFso6W+1jE2/2G0ckQlqRGnP/QBk0aHzP7xTWw=";
+    name = "OpenFOAM-v${finalAttrs.version}.tar.gz";
+    hash = "sha256-3aw9Tx5MvQPm3HKWsLLeauP04aMZ9I6bY+1e9ojLlTw=";
   };
 
   sourceRoot = ".";
@@ -49,7 +52,38 @@ stdenv.mkDerivation (finalAttrs: {
     flex
     gnum4
     openmpi.dev
-  ];
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin python3;
+
+  # Rename colliding files before they can overwrite each other during unpack.
+  unpackPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preUnpack
+        python3 ${./unpack-darwin.py} "$src" source
+        runHook postUnpack
+      ''
+    else
+      null;
+
+  # Put the source tree where patchPhase expects it.
+  unpackCmd =
+    if stdenv.hostPlatform.isDarwin then
+      null
+    else
+      ''
+        tar xf "$curSrc" --strip-components=1 --one-top-level=source --mode=+w --warning=no-timestamp
+      '';
+
+  # Prevent system header shadowing and forward the queued wmake target to addr2line.
+  prePatch =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        patch -d source -p1 < ${./darwin-include-paths.patch}
+        patch -d source -p1 < ${./darwin-addr2line-target.patch}
+      ''
+    else
+      null;
 
   patchPhase =
     let
diff --git a/pkgs/by-name/op/openfoam-unwrapped/unpack-darwin.py b/pkgs/by-name/op/openfoam-unwrapped/unpack-darwin.py
new file mode 100644
index 000000000000..0adc111ba070
--- /dev/null
+++ b/pkgs/by-name/op/openfoam-unwrapped/unpack-darwin.py
@@ -0,0 +1,160 @@
+import re
+import sys
+import tarfile
+from collections import defaultdict
+from pathlib import Path, PurePosixPath
+
+
+SOURCE_DIRECTORIES = {"applications", "modules", "src"}
+SOURCE_SUFFIXES = {
+    ".c", ".cc", ".cpp", ".cxx", ".cver",
+    ".h", ".hh", ".hpp", ".hxx",
+    ".i", ".inl",
+    ".tcc", ".txx",
+    ".l", ".y",
+}
+DIRECTORY_RENAMES = {
+    name: f"Foam{name}"
+    for name in (
+        "BasicChemistryModel",
+        "CombustionModel",
+        "InterfaceCompositionModel",
+        "LduMatrix",
+        "LeastSquaresGrad",
+        "PrimitivePatch",
+        "Reactions",
+        "Tensor2D",
+    )
+}
+
+# The tensor tests also install executables whose names differ only by case.
+TENSOR_TEST_RENAMES = {
+    "Test-Tensor2D": "Test-FoamTensor2D",
+    "Test-Tensor2D.C": "Test-FoamTensor2D.C",
+}
+
+# This case uses two distinct field names, B and b, at runtime as well.
+UNSUPPORTED_TUTORIAL = PurePosixPath(
+    "tutorials/combustion/PDRFoam/flamePropagationWithObstacles"
+)
+
+
+def find_file_renames(paths):
+    # Clang searches several lnInclude directories. Case-only spellings can
+    # shadow each other there even when they are in distinct source trees.
+    spellings_by_name = defaultdict(set)
+    for path in paths:
+        if (
+            not path.parts
+            or path.parts[0] not in SOURCE_DIRECTORIES
+            or path.suffix.casefold() not in SOURCE_SUFFIXES
+        ):
+            continue
+
+        name = path.name
+        spellings_by_name[name.casefold()].add(name)
+
+    # The last spelling in sorted order keeps its original name.
+    names_to_rename = []
+    for spellings in spellings_by_name.values():
+        sorted_spellings = sorted(spellings)
+        names_to_rename.extend(sorted_spellings[:-1])
+
+    file_renames = TENSOR_TEST_RENAMES.copy()
+    used_names = set(spellings_by_name)
+
+    for name in names_to_rename:
+        new_name = file_renames.get(name, f"Foam{name}")
+        folded_name = new_name.casefold()
+
+        if folded_name in used_names:
+            raise ValueError(f"Cannot rename {name}: {new_name} is already used")
+
+        used_names.add(folded_name)
+        file_renames[name] = new_name
+
+    return file_renames
+
+
+def rename_path(path, path_renames):
+    return "/".join(path_renames.get(part, part) for part in path.split("/"))
+
+
+def renamed_members(entries, path_renames):
+    used_paths = set()
+    for member, relative_path in entries:
+        if (
+            not relative_path.parts
+            or relative_path.is_relative_to(UNSUPPORTED_TUTORIAL)
+        ):
+            continue
+
+        name = rename_path(relative_path.as_posix(), path_renames)
+        folded_name = name.casefold()
+
+        if folded_name in used_paths:
+            raise ValueError(f"Case-insensitive source path collision: {name}")
+        used_paths.add(folded_name)
+
+        link_target = rename_path(member.linkname, path_renames)
+        if member.islnk():
+            # Hard-link targets include the archive's top-level directory.
+            link_target = link_target.split("/", 1)[1]
+        yield member.replace(name=name, linkname=link_target)
+
+
+def rewrite_references(source_files, file_renames, path_renames):
+    file_pattern = "(?:" + "|".join(map(re.escape, file_renames)) + ")"
+    directory_pattern = "(?:" + "|".join(map(re.escape, DIRECTORY_RENAMES)) + ")"
+    name_character = r"[\w.+-]"
+
+    reference_patterns = [
+        # Match the entire token-pasted fragment, such as ## Cloud.H, to preserve it.
+        rf"##(?:[ \t]|\\\r?\n)*{file_pattern}(?!{name_character})",
+
+        # File names can stand alone, for example in #include directives.
+        rf"(?<!{name_character}){file_pattern}(?!{name_character})",
+
+        # A slash distinguishes directory names from ordinary C++ identifiers.
+        rf"(?<!{name_character}){directory_pattern}(?=/)",
+        rf"(?<=/){directory_pattern}(?!{name_character})",
+    ]
+    references = re.compile("|".join(reference_patterns).encode())
+    replacements = {
+        name.encode(): new_name.encode() for name, new_name in path_renames.items()
+    }
+
+    for path in source_files:
+        original = path.read_bytes()
+        if b"\0" in original:
+            continue
+
+        updated = references.sub(
+            lambda match: replacements.get(match[0], match[0]), original
+        )
+        if updated != original:
+            path.write_bytes(updated)
+
+
+def unpack(archive_path, destination):
+    with tarfile.open(archive_path, "r:gz") as archive:
+        entries = []
+        for member in archive.getmembers():
+            # Strip the archive's top-level directory from each path.
+            parts = PurePosixPath(member.name).parts
+            entries.append((member, PurePosixPath(*parts[1:])))
+
+        file_renames = find_file_renames(
+            path for member, path in entries if not member.isdir()
+        )
+        path_renames = file_renames | DIRECTORY_RENAMES
+        # Check for path collisions before writing any files.
+        members = list(renamed_members(entries, path_renames))
+        archive.extractall(destination, members, filter="data")
+
+    source_files = (destination / member.name for member in members if member.isfile())
+    rewrite_references(source_files, file_renames, path_renames)
+
+
+if __name__ == "__main__":
+    unpack(sys.argv[1], Path(sys.argv[2]))
