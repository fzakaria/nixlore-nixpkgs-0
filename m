From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-patchelf: Include transitive dlopen dependencies for musl
Date: Thu, 01 Jan 2026 00:24:52 +0000
Message-ID: <475746.patch.b732cae45613@nixpkgs.nixlore.dev>
In-Reply-To: <475746@nixpkgs.nixlore.dev>
References: <475746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475746/commits/b732cae45613d94459e4297047149c2eb787752d
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

musl uses only the executable's rpath when resolving dependencies for
dlopen(). As a result, .note.dlopen dependencies from shared libraries
must be copied to the executable.

This fixes systemd executables that rely on functionality dlopened from
libsystemd-shared. For example, before:

    $ /nix/store/xxx-systemd-258.2/lib/systemd/systemd-modules-load
    Failed to initialize libkmod context: Not supported
    $ echo $?
    1

and after:

    $ /nix/store/yyy-systemd-258.2/lib/systemd/systemd-modules-load
    $ echo $?
    0

The additional rpath entries are unnecessary but harmless on glibc, as
glibc also searches the rpath of already-loaded libraries, which are the
same paths added to the executable here.
---
 .../au/auto-patchelf/source/auto-patchelf.py   | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
index 360756375f48..317e3182a980 100644
--- a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
+++ b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
@@ -190,7 +190,7 @@ def populate_cache(initial: list[Path], recursive: bool =False) -> None:
                     rpath = [Path(p) for p in get_rpath(elf)
                                      if p and '$ORIGIN' not in p]
                     lib_dirs += rpath
-                    soname_cache[(path.name, arch)].append((resolved.parent, osabi))
+                    soname_cache[(path.name, arch)].append((resolved, osabi))
 
             except ELFError:
                 # Not an ELF file in the right format
@@ -295,6 +295,7 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
     # failing at the first one, because it's more useful when working
     # on a new package where you don't yet know the dependencies.
     for dep in file_dependencies:
+        found_dependency = None
         was_found = False
         for candidate in dep:
 
@@ -327,14 +328,15 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
             is_libc = (libc_lib / candidate).is_file()
 
             if candidate.is_absolute() and candidate.is_file():
+                found_dependency = candidate
                 was_found = True
                 break
             elif is_libc and not keep_libc:
                 was_found = True
                 break
             elif found_dependency := find_dependency(candidate.name, file_arch, file_osabi):
-                origin_rpath_entry = find_first_matching_rpath_with_origin(path, found_dependency, existing_rpaths) if preserve_origin else None
-                rpath.append(origin_rpath_entry or found_dependency)
+                origin_rpath_entry = find_first_matching_rpath_with_origin(path, found_dependency.parent, existing_rpaths) if preserve_origin else None
+                rpath.append(origin_rpath_entry or found_dependency.parent)
                 dependencies.append(Dependency(path, candidate, found=True))
                 print(f"    {candidate} -> found: {found_dependency}")
                 was_found = True
@@ -343,6 +345,16 @@ def auto_patchelf_file(path: Path, runtime_deps: list[Path], append_rpaths: list
                 was_found = True
                 break
 
+        # dlopen() on musl libc searches only the executable's rpath, so its
+        # dependency set must include all transitively dlopened dependencies
+        if file_is_dynamic_executable and found_dependency:
+            try:
+                with open_elf(found_dependency) as elf:
+                    file_dependencies += get_dlopen_dependencies(elf)
+            except ELFError:
+                print(f"expected {found_dependency} to be a shared library")
+                pass
+
         if not was_found:
             dep_name = dep[0] if len(dep) == 1 else f"any({', '.join(map(str, dep))})"
             dependencies.append(Dependency(path, dep_name, found=False))
