From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] glibc: read a per-DSO resolution-cache note and generate it by default
Date: Fri, 26 Jun 2026 16:51:55 +0000
Message-ID: <535735.patch.81c05f45784c@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735/commits/81c05f45784c5f5304dd0474f1671407e9188cd6
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Teaches the dynamic loader to read a .note.nixos.ldcache PT_NOTE (type
0x63a86cb6, owner "NixOS") written by `patchelf --build-resolution-cache`,
resolving DT_NEEDED entries directly instead of searching every DT_RUNPATH
directory for every soname. This is the /nix/store dynamic-linker "stat
storm", NixOS/nixpkgs#481620. The note is consulted after LD_LIBRARY_PATH
and before the DT_RUNPATH walk, so LD_LIBRARY_PATH, LD_PRELOAD and
/run/opengl-driver overrides keep working.

This wires the cache in by default, which is a staging-class mass rebuild:

  * ldcache.patch is applied to the default glibc (common.nix). The reader
    walks PT_NOTE segments like glibc's own _dl_process_pt_gnu_property
    (segment p_align, the `(note + 1) - start < size` bound,
    ELF_NOTE_NEXT_OFFSET) and only dereferences segments covered by a
    PT_LOAD. Lookups return pointers into the mapped note and hold no heap
    across calls that can signal, so error paths cannot leak. "=<path>"
    entries are opened directly (traced as "trying cached file=" under
    LD_DEBUG=libs) and "?<dir>" entries still search the directory at run
    time, preserving glibc-hwcaps selection and runtime-populated
    directories. If the binary's RUNPATH contains empty or relative
    components the note is ignored (verdict cached per link map), keeping
    current-directory search order intact.

  * generate-ld-cache.sh becomes a stdenv fixup hook on glibc hosts (native
    and cross): it runs `patchelf --build-resolution-cache` over each
    output's ELF files at the end of postFixup, after autoPatchelfHook has
    finalised the interpreter and RPATH, since the note must be the last
    ELF mutation. It forwards the package's patchelfFlags, runs per file so
    one bad file cannot silently strip notes from the rest, honours
    dontPatchELF (unless autoPatchelfHook still rewrites the binary), and
    fails the build on a stale pre-existing note, which would otherwise
    override the binary's actual RUNPATH at run time. Opt out per
    derivation with dontGenerateLDCache (documented in the stdenv manual).

tests.glibc-resolution-cache exercises both halves as they ship: the note
is written by the normal fixup hooks and read by the default loader. It
asserts via LD_DEBUG that noted binaries resolve without probing decoy
RUNPATH directories (and that the note is named as the source), that a
no-note control still probes them, that LD_LIBRARY_PATH still overrides
the cached path, that an empty RUNPATH component disables the note so
current-directory order still applies, and that a directory absent at
build time but populated at run time still wins over the note's exact
entry.

Credit to pennae for the original approach (NixOS/nixpkgs#207893); the note
format and type match the patchelf writer.

Assisted-by: Claude Code (Claude Opus 4.8, Claude Sonnet 5, Claude Fable 5)
Co-authored-by: pennae <github@quasiparticle.net>
---
 doc/redirects.json                            |   3 +
 doc/stdenv/stdenv.chapter.md                  |   4 +
 .../manual/release-notes/rl-2611.section.md   |   2 +
 .../setup-hooks/generate-ld-cache.sh          | 138 ++++++++
 pkgs/development/libraries/glibc/common.nix   |   8 +
 .../development/libraries/glibc/ldcache.patch | 323 ++++++++++++++++++
 pkgs/stdenv/cross/default.nix                 |  11 +-
 pkgs/stdenv/linux/default.nix                 |  12 +-
 pkgs/test/default.nix                         |   2 +
 pkgs/test/glibc-resolution-cache/default.nix  | 201 +++++++++++
 pkgs/top-level/all-packages.nix               |  16 +
 11 files changed, 718 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/build-support/setup-hooks/generate-ld-cache.sh
 create mode 100644 pkgs/development/libraries/glibc/ldcache.patch
 create mode 100644 pkgs/test/glibc-resolution-cache/default.nix

diff --git a/doc/redirects.json b/doc/redirects.json
index d21aa2dde8d0..2841d6365f01 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1322,6 +1322,9 @@
   "var-stdenv-stripExclude": [
     "index.html#var-stdenv-stripExclude"
   ],
+  "var-stdenv-dontGenerateLDCache": [
+    "index.html#var-stdenv-dontGenerateLDCache"
+  ],
   "var-stdenv-dontPatchELF": [
     "index.html#var-stdenv-dontPatchELF"
   ],
diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
index afcc6cf807c1..715569387523 100644
--- a/doc/stdenv/stdenv.chapter.md
+++ b/doc/stdenv/stdenv.chapter.md
@@ -1010,6 +1010,10 @@ stdenv.mkDerivation {
 }
 ```
 
+##### `dontGenerateLDCache` {#var-stdenv-dontGenerateLDCache}
+
+If set, the fixup phase does not write the `.note.nixos.ldcache` resolution-cache note into the package's ELF files. The note records, per binary, where each `DT_NEEDED` library resolved at build time, letting the patched glibc loader skip the run-path directory walk at program startup. Set this for binaries that must not be rewritten after the build, for example ones that verify their own bytes at run time. Only applies to Linux hosts using glibc.
+
 ##### `dontPatchELF` {#var-stdenv-dontPatchELF}
 
 If set, the `patchelf` command is not used to remove unnecessary `RPATH` entries. Only applies to Linux.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index aaf1554cf398..d6daef28767d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -52,6 +52,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- glibc now reads a per-binary `.note.nixos.ldcache` resolution-cache note recording where each `DT_NEEDED` library resolved at build time, and the standard environment writes it into every ELF file during the fixup phase (via `patchelf --build-resolution-cache`). This eliminates most of the failing `openat`/`stat` calls the dynamic loader used to make while walking long `/nix/store` run paths, speeding up program startup. Runtime overrides keep working: `LD_LIBRARY_PATH` is consulted before the note, and run-path directories that could not be resolved at build time (such as `/run/opengl-driver/lib`) are still searched at run time. Packages can opt out per derivation with [`dontGenerateLDCache`](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-dontGenerateLDCache).
+
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
 - `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
diff --git a/pkgs/build-support/setup-hooks/generate-ld-cache.sh b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
new file mode 100644
index 000000000000..e33f7ecade1d
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/generate-ld-cache.sh
@@ -0,0 +1,138 @@
+# shellcheck shell=bash
+
+# The NixOS resolution-cache note records, for each binary, the resolved paths
+# of its DT_NEEDED libraries.  It must therefore be written only after every
+# other tool that rewrites ELF files has finished, so that it reflects the final
+# interpreter and RPATH.  In particular autoPatchelfHook rewrites those in
+# postFixup, which runs after ordinary fixupOutput hooks; writing the note in
+# fixupOutput would record pre-autoPatchelf state and leave a stale note on the
+# final binary.
+#
+# We defer note generation to the end of postFixup.  Registering it from
+# preFixup (which runs once, after every setup hook has been sourced) guarantees
+# it is appended to postFixupHooks *after* autoPatchelfHook's own postFixup
+# hook, which is appended at setup-hook source time.
+
+preFixupHooks+=(_registerGenerateLDCache)
+
+_registerGenerateLDCache() {
+    postFixupHooks+=(_generateLDCacheAllOutputs)
+}
+
+_generateLDCacheAllOutputs() {
+    # dontGenerateLDCache is this hook's own, purpose-built opt-out; always
+    # honour it. dontPatchELF alone is *not* a reliable signal to also skip:
+    # it only gates patchelf's own --shrink-rpath pass (patchelf/setup-hook.sh),
+    # not autoPatchelfHook's interpreter/RPATH rewrite (gated separately by
+    # dontAutoPatchelf). If autoPatchelfHook is active it still finalises the
+    # ELF before this hook runs (see the ordering comment above), so the note
+    # it would produce is correct regardless of dontPatchELF -- e.g. the
+    # dotnet SDK sets dontPatchELF for an unrelated RPATH-preservation reason
+    # but still runs autoPatchelfHook, and must not be excluded on that basis.
+    # Only skip on dontPatchELF when autoPatchelfHook additionally will not
+    # run either, which is the genuine "keep patchelf away from this binary
+    # entirely" case (e.g. ghc's Android-prebuilt binaries).  autoPatchelfHook
+    # presence is detected via its documented `autoPatchelf` command, not its
+    # private postFixup function, whose name auto-patchelf.sh itself plans to
+    # retire (see the XXX comment there).
+    if [ -n "${dontGenerateLDCache-}" ]; then return 0; fi
+    if [ -n "${dontPatchELF-}" ] \
+        && { [ -n "${dontAutoPatchelf-}" ] || ! declare -F autoPatchelf > /dev/null; }; then
+        return 0
+    fi
+
+    local -a patchelfFlagsArray=()
+    concatTo patchelfFlagsArray patchelfFlags
+    # Forward a package's own patchelfFlags (e.g. --no-clobber-old-sections,
+    # which firefox-family packages rely on to protect relrhack's manually
+    # laid-out relocations) so this hook's own patchelf invocation doesn't
+    # undo protections the package already asked for. --force-rpath is
+    # dropped because patchelf refuses to combine it with
+    # --build-resolution-cache; nothing in nixpkgs sets both today, but don't
+    # propagate a combination patchelf itself rejects.
+    local -a ldCacheFlags=()
+    local flag
+    for flag in "${patchelfFlagsArray[@]}"; do
+        [ "$flag" = "--force-rpath" ] && continue
+        ldCacheFlags+=("$flag")
+    done
+
+    local output
+    for output in $(getAllOutputNames); do
+        generateLDCache "${!output}" "${ldCacheFlags[@]}"
+    done
+}
+
+# Only ET_EXEC (2) and ET_DYN (3) objects can have DT_NEEDED entries.  Feeding
+# anything else to patchelf (ET_REL relocatable objects such as glibc's crt*.o
+# or kernel modules) makes it abort with "wrong ELF type" and print a spurious
+# per-file warning below for a file that was never going to need a note.
+_isELFLoadable() {
+    local bytes
+    local -a b
+    # Bytes 0 to 17 of the ELF header: e_ident[EI_DATA] at index 5 gives the
+    # byte order (1 is LSB, 2 is MSB); e_type is the half word at offset 16 in
+    # the file's own byte order.
+    bytes=$(od -A n -N 18 -t u1 "$1" | tr '\n' ' ')
+    read -r -a b <<< "$bytes"
+    local etype
+    if [ "${b[5]:-0}" -eq 2 ]; then
+        etype=$(( ${b[16]:-0} * 256 + ${b[17]:-0} ))
+    else
+        etype=$(( ${b[16]:-0} + ${b[17]:-0} * 256 ))
+    fi
+    [ "$etype" -eq 2 ] || [ "$etype" -eq 3 ]
+}
+
+generateLDCache() {
+    local dir="$1"
+    shift
+    local -a extraFlags=("$@")
+    [ -e "$dir" ] || return 0
+
+    local i
+    local -a elfs=()
+    # Exclude only files inside a .build-id/ directory component (debug-info
+    # hardlink trees, same idiom as audit-tmpdir.sh); a substring match would
+    # silently skip legitimately named files like libfoo.build-id-helper.so.
+    while IFS= read -r -d '' i; do
+        if ! isELF "$i" || ! _isELFLoadable "$i"; then continue; fi
+        elfs+=("$i")
+    done < <(find "$dir" -type f -not -path '*/.build-id/*' -print0)
+
+    [ "${#elfs[@]}" -eq 0 ] && return 0
+
+    echo "generating LD cache for ${#elfs[@]} ELF file(s) in $dir"
+    # The cache is only a resolution hint; the patched loader falls back to the
+    # normal RUNPATH walk without it, so a file that simply cannot get a note
+    # is non-fatal.  Run patchelf once per file rather than batching many
+    # files into one invocation: patchelf has no per-file exception handling,
+    # so a single file that trips one of its internal errors aborts its whole
+    # process, which would silently leave every file ordered after it in a
+    # shared batch without a note.  Warn per file, naming the file, so
+    # regressions are attributable instead of anonymous.
+    #
+    # One failure is fatal: a pre-existing note that no longer matches
+    # (patchelf: "a resolution cache note is already present") means a
+    # note-unaware tool rewrote this binary after its note was generated, and
+    # the patched loader would trust the stale resolution over the binary's
+    # actual RUNPATH.  Shipping that is silent misresolution, so fail the
+    # build.  The string match is coupled to patchelf's wording
+    # (src/patchelf.cc); if it ever drifts we degrade to the warning, never
+    # to a spurious failure.
+    local f err
+    for f in "${elfs[@]}"; do
+        if err=$(@patchelf@ "${extraFlags[@]}" --build-resolution-cache "$f" 2>&1); then
+            if [ -n "$err" ]; then printf '%s\n' "$err" >&2; fi
+        else
+            printf '%s\n' "$err" >&2
+            if [[ "$err" == *"resolution cache note is already present"* ]]; then
+                echo "error: stale resolution-cache note on $f;" \
+                    "a note-unaware patchelf rewrote this binary after its note was generated." \
+                    "Rebuild it from an unpatched original or set dontGenerateLDCache." >&2
+                exit 1
+            fi
+            echo "warning: ld cache generation failed for $f" >&2
+        fi
+    done
+}
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index a013a2db2f0c..0f273a7b69a3 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -99,6 +99,14 @@ stdenv.mkDerivation (
 
       ./fix-x64-abi.patch
 
+      # Read a per-DSO library resolution cache (the .note.nixos.ldcache
+      # PT_NOTE written by `patchelf --build-resolution-cache`) so the loader
+      # resolves DT_NEEDED entries directly, without searching every
+      # DT_RUNPATH directory for every soname. This removes the storm of
+      # failing openat()/stat() syscalls that slows /nix/store startup.
+      # See https://github.com/NixOS/nixpkgs/issues/481620.
+      ./ldcache.patch
+
       # https://github.com/NixOS/nixpkgs/pull/137601
       ./nix-nss-open-files.patch
 
diff --git a/pkgs/development/libraries/glibc/ldcache.patch b/pkgs/development/libraries/glibc/ldcache.patch
new file mode 100644
index 000000000000..f674ad74600f
--- /dev/null
+++ b/pkgs/development/libraries/glibc/ldcache.patch
@@ -0,0 +1,323 @@
+diff --git a/elf/dl-load.c b/elf/dl-load.c
+index 00b9da9..ff6f208 100644
+--- a/elf/dl-load.c
++++ b/elf/dl-load.c
+@@ -1920,6 +1920,182 @@ _dl_lookup_map (Lmid_t nsid, const char *name)
+   return NULL;
+ }
+ 
++/* A binary patched with "patchelf --build-resolution-cache" carries a PT_NOTE
++   (NT_NIXOS_LD_CACHE) whose descriptor is a sequence of NUL-terminated
++   (needed, path-list) string pairs, terminated by an extra NUL byte after
++   the final path-list.  Each path-list element is either "=<absolute-path>"
++   (open it directly) or "?<dir>" (search that directory, e.g. a
++   $ORIGIN-relative or glibc-hwcaps entry).  Consulting it lets
++   _dl_map_new_object resolve a binary's direct dependencies without walking
++   every DT_RUNPATH directory, avoiding the storm of failing openat()/stat()
++   syscalls that slows /nix/store startup.  */
++
++static const char *
++_dl_find_nixos_cache (struct link_map *loader)
++{
++  const ElfW(Phdr) *phdr = loader->l_phdr;
++  const ElfW(Phdr) *pend = phdr + loader->l_phnum;
++  for (; phdr != pend; phdr++)
++    {
++      if (phdr->p_type != PT_NOTE)
++        continue;
++
++      /* Only PT_LOAD segments are mapped, so a PT_NOTE not fully covered by
++         one (spec-legal, e.g. produced by post-processing tools) would point
++         at unmapped memory.  Stock loaders never dereference such segments
++         (the generic _dl_process_pt_note is empty and the x86 property
++         reader has its own gates); skip them rather than fault.  The
++         comparisons are written subtraction-style so an inconsistent header
++         cannot wrap the address arithmetic.  */
++      bool covered = false;
++      for (const ElfW(Phdr) *ld = loader->l_phdr; ld != pend; ld++)
++        if (ld->p_type == PT_LOAD
++            && phdr->p_vaddr >= ld->p_vaddr
++            && phdr->p_memsz <= ld->p_memsz
++            && phdr->p_vaddr - ld->p_vaddr <= ld->p_memsz - phdr->p_memsz)
++          {
++            covered = true;
++            break;
++          }
++      if (!covered)
++        continue;
++
++      /* Walk the notes exactly like _dl_process_pt_gnu_property: bound the
++         header read with (note + 1) - start < size, and advance with
++         ELF_NOTE_NEXT_OFFSET using the segment's own p_align.  A walk with a
++         fixed alignment desyncs on segments whose p_align differs (e.g. an
++         8-byte-aligned .note.gnu.property) and can then run off the mapping.  */
++      const ElfW(Nhdr) *note = (const void *) (phdr->p_vaddr + loader->l_addr);
++      const ElfW(Addr) size = phdr->p_memsz;
++      ElfW(Addr) align = phdr->p_align;
++      /* Notes are at least 4-byte aligned; guard a bogus p_align so the
++         ALIGN_UP inside ELF_NOTE_NEXT_OFFSET cannot misbehave.  */
++      if (align < 4)
++        align = 4;
++      const ElfW(Addr) start = (ElfW(Addr)) note;
++
++      while ((ElfW(Addr)) (note + 1) - start < size)
++        {
++          /* Bound the name read against the segment before memcmp: a
++             truncated final note could otherwise claim a 6-byte name that
++             runs past the mapping.  && short-circuits, so the memcmp only
++             runs once the 6 bytes are known to be in bounds.  */
++          if (note->n_namesz == sizeof ELF_NOTE_NIXOS
++              && note->n_type == NT_NIXOS_LD_CACHE
++              && (ElfW(Addr)) ((const char *) (note + 1) + note->n_namesz)
++                   - start <= size
++              && memcmp (note + 1, ELF_NOTE_NIXOS, sizeof ELF_NOTE_NIXOS) == 0)
++            {
++              const char *desc = (const char *) note
++                                 + ELF_NOTE_DESC_OFFSET (note->n_namesz, align);
++              /* The descriptor must lie within the segment and end with two
++                 NULs.  The first terminates the final path-list string; the
++                 second is the zero-length needed-name sentinel checked by
++                 entries[0] in _dl_lookup_nixos_cache.  Together they keep the
++                 parser in bounds.  descsz >= 2 is required for the two reads
++                 below; > 2 also rejects a bare "\0\0" descriptor carrying no
++                 pairs.  Compare via the subtraction desc_off rather than
++                 "desc + n_descsz <= start + size": on a 32-bit target
++                 ElfW(Addr) is only 32 bits, and adding the untrusted
++                 n_descsz straight to a pointer can wrap back into range,
++                 defeating an address-comparison bound.  desc_off itself
++                 cannot overflow: desc was derived from note, which the loop
++                 above already established lies at or after start.  */
++              const ElfW(Addr) desc_off = (ElfW(Addr)) desc - start;
++              if (note->n_descsz > 2
++                  && desc_off <= size
++                  && note->n_descsz <= size - desc_off
++                  && desc[note->n_descsz - 2] == '\0'
++                  && desc[note->n_descsz - 1] == '\0')
++                return desc;
++              return (const char *) -1;
++            }
++
++          note = ((const void *) note
++                  + ELF_NOTE_NEXT_OFFSET (note->n_namesz, note->n_descsz,
++                                          align));
++        }
++    }
++
++  return (const char *) -1;
++}
++
++/* Look NAME up in LOADER's resolution cache.  On a hit, return a pointer
++   to the recorded path list inside the mapped note (valid for the object's
++   lifetime, nothing is allocated); otherwise return NULL.  */
++static const char *
++_dl_lookup_nixos_cache (struct link_map *loader, const char *name)
++{
++  if (loader == NULL)
++    return NULL;
++
++  if (loader->l_nixos_resolve_cache == NULL)
++    loader->l_nixos_resolve_cache = _dl_find_nixos_cache (loader);
++
++  if (loader->l_nixos_resolve_cache == (const char *) -1)
++    return NULL;
++
++  /* The walk below stays within the descriptor because _dl_find_nixos_cache
++     validated that it lies within the note segment and ends in two NULs: the
++     final NUL backstops every strlen, and the epath[0] check rejects a
++     dangling needed-string, so entries never advances past that last NUL.  */
++  const char *entries = loader->l_nixos_resolve_cache;
++  while (entries[0] != '\0')
++    {
++      const char *ename = entries;
++      const char *epath = ename + strlen (ename) + 1;
++      if (epath[0] == '\0')
++        {
++          /* Malformed cache; stop trusting it.  */
++          loader->l_nixos_resolve_cache = (const char *) -1;
++          return NULL;
++        }
++      if (strcmp (name, ename) == 0)
++        return epath;
++      entries = epath + strlen (epath) + 1;
++    }
++
++  return NULL;
++}
++
++/* Return true if LOADER's RUNPATH is stable enough for the resolution cache
++   to replace the normal directory walk.  Empty and relative RUNPATH
++   components are runtime-dependent because they are resolved against the
++   caller's current directory; a recorded later hit must not bypass them.
++   The verdict is a pure function of the object's RUNPATH, so it is computed
++   once and cached on the link map: re-deriving it later would wrongly flip
++   to unstable after open_path marks a fully-nonexistent l_runpath_dirs dead
++   with (void *) -1, permanently disabling the note for that object.  */
++static bool
++_dl_nixos_cache_runpath_stable (struct link_map *loader)
++{
++  if (loader == NULL)
++    return true;
++
++  if (loader->l_nixos_runpath_stable == 0)
++    {
++      signed char stable = 1;
++      if (loader->l_info[DT_RUNPATH] != NULL)
++        {
++          if (!cache_rpath (loader, &loader->l_runpath_dirs, DT_RUNPATH,
++                            "RUNPATH"))
++            stable = -1;
++          else
++            for (struct r_search_path_elem **dirs
++                   = loader->l_runpath_dirs.dirs;
++                 *dirs != NULL; ++dirs)
++              if ((*dirs)->dirnamelen == 0 || (*dirs)->dirname[0] != '/')
++                {
++                  stable = -1;
++                  break;
++                }
++        }
++      loader->l_nixos_runpath_stable = stable;
++    }
++
++  return loader->l_nixos_runpath_stable > 0;
++}
++
+ /* Map in the shared object file NAME.  */
+ 
+ struct link_map *
+@@ -1930,6 +2106,7 @@ _dl_map_new_object (struct link_map *loader, const char *name,
+   const char *origname = NULL;
+   char *realname;
+   char *name_copy;
++  const char *rescache;
+   struct link_map *l;
+   struct filebuf fb;
+ 
+@@ -2030,6 +2207,76 @@ _dl_map_new_object (struct link_map *loader, const char *name,
+ 			loader ?: GL(dl_ns)[LM_ID_BASE]._ns_loaded,
+ 			LA_SER_LIBPATH, &found_other_class);
+ 
++      /* Try the DT_NEEDED resolution cache written by patchelf
++         --build-resolution-cache.  Consulted after LD_LIBRARY_PATH so that
++         overrides keep working.  If RUNPATH contains runtime-dependent
++         components (empty or relative entries), skip the hint: such
++         components must be searched at execution time before any recorded
++         later hit can be trusted.  */
++      if (fd == -1
++          && _dl_nixos_cache_runpath_stable (loader)
++          && (rescache = _dl_lookup_nixos_cache (loader, name)) != NULL)
++        {
++          /* Walk the ':'-separated path list in place: it lives in the
++             loader's mapped note, and open_verify and decompose_rpath can
++             signal errors (longjmp) past this frame, so no heap may be
++             held across them.  Each element is copied into a stack buffer
++             only to NUL-terminate it; an element longer than any openable
++             path cannot resolve and is skipped.  */
++          const char *entry = rescache;
++          while (entry[0] != '\0' && fd == -1)
++            {
++              const char *end = strchr (entry, ':');
++              size_t len = end != NULL ? (size_t) (end - entry)
++                                       : strlen (entry);
++              char buf[4096];
++              if (len > 0 && len < sizeof buf)
++                {
++                  memcpy (buf, entry, len);
++                  buf[len] = '\0';
++                  if (buf[0] == '?')
++                    {
++                      /* A directory the loader must still search itself.  */
++                      struct r_search_path_struct sp;
++                      sp.dirs = NULL;
++                      if (decompose_rpath (&sp, buf + 1, loader, "RESCACHE"))
++                        {
++                          fd = open_path (name, namelen, mode, &sp, &realname,
++                                          &fb, loader, LA_SER_RUNPATH,
++                                          &found_other_class);
++                          if (sp.dirs != (void *) -1)
++                            free (sp.dirs);
++                        }
++                    }
++                  else if (buf[0] == '=')
++                    {
++                      /* An exact path; open it directly, duplicating the
++                         name only after success like the ld.so.cache path
++                         does: open_verify signals on a fatally malformed
++                         file, and a preallocated copy would leak.  */
++                      if (__glibc_unlikely (GLRO(dl_debug_mask)
++                                            & DL_DEBUG_LIBS))
++                        _dl_debug_printf ("  trying cached file=%s\n",
++                                          buf + 1);
++                      fd = open_verify (buf + 1, -1, &fb,
++                                        loader ?: GL(dl_ns)[nsid]._ns_loaded,
++                                        LA_SER_RUNPATH, mode,
++                                        &found_other_class, false);
++                      if (fd != -1)
++                        {
++                          realname = __strdup (buf + 1);
++                          if (realname == NULL)
++                            {
++                              __close_nocancel (fd);
++                              fd = -1;
++                            }
++                        }
++                    }
++                }
++              entry = end != NULL ? end + 1 : entry + len;
++            }
++        }
++
+       /* Look at the RUNPATH information for this binary.  */
+       if (fd == -1 && loader != NULL
+ 	  && cache_rpath (loader, &loader->l_runpath_dirs,
+diff --git a/elf/elf.h b/elf/elf.h
+index 2f29a47..10e4ea9 100644
+--- a/elf/elf.h
++++ b/elf/elf.h
+@@ -1303,12 +1303,24 @@ typedef struct
+ /* Note entries for freedesktop.org have this name.  */
+ #define ELF_NOTE_FDO		"FDO"
+ 
++/* Note entries for Nixpkgs/NixOS have this name.  */
++#define ELF_NOTE_NIXOS	"NixOS"
++
+ /* Defined types of notes for Solaris.  */
+ 
+ /* Value of descriptor (one word) is desired pagesize for the binary.  */
+ #define ELF_NOTE_PAGESIZE_HINT	1
+ 
+ 
++/* Defined note types for Nixpkgs/NixOS systems.  */
++
++/* Linker resolution cache.  The descriptor is a sequence of NUL-terminated
++   (needed, path-list) string pairs written by patchelf
++   --build-resolution-cache; the loader uses it to resolve DT_NEEDED entries
++   without searching DT_RUNPATH.  */
++#define NT_NIXOS_LD_CACHE	0x63a86cb6
++
++
+ /* Defined note types for GNU systems.  */
+ 
+ /* ABI information.  The descriptor consists of words:
+diff --git a/include/link.h b/include/link.h
+index 41e5e54..cef4889 100644
+--- a/include/link.h
++++ b/include/link.h
+@@ -346,6 +346,17 @@ struct link_map
+     size_t l_relro_size;
+ 
+     unsigned long long int l_serial;
++
++    /* Cached pointer into this object's NixOS linker resolution note
++       (NT_NIXOS_LD_CACHE), or (const char *) -1 once known to be absent.  */
++    const char *l_nixos_resolve_cache;
++
++    /* Whether this object's DT_RUNPATH is free of runtime-dependent
++       components, so the resolution note may replace the directory walk:
++       0 = not yet determined, 1 = stable, -1 = unstable.  Cached because
++       the verdict must survive open_path later marking a fully-nonexistent
++       l_runpath_dirs dead with (void *) -1.  */
++    signed char l_nixos_runpath_stable;
+   };
+ 
+ #include <dl-relocate-ld.h>
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index f2adc91e2bb1..6fbcb680cbd5 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -67,8 +67,17 @@ lib.init bootStages
           hasCC = false;
 
           extraNativeBuildInputs =
-            old.extraNativeBuildInputs
+            # The resolution-cache hook is only useful when the host runs the
+            # patched glibc loader: drop a copy inherited from a glibc-Linux
+            # build platform's stdenv (dead weight for musl/static hosts) and
+            # add the hook for glibc hosts regardless of build platform (a
+            # darwin-built cross stdenv never inherited it).  The name match
+            # is the hook's makeSetupHook name in all-packages.nix.
+            lib.filter (p: (p.name or "") != "generate-ld-cache-hook") old.extraNativeBuildInputs
             ++ lib.optionals (hostPlatform.isLinux && !buildPlatform.isLinux) [ buildPackages.patchelf ]
+            ++ lib.optionals (hostPlatform.isLinux && hostPlatform.libc == "glibc") [
+              buildPackages.generateLdCacheHook
+            ]
             ++ lib.optional (
               let
                 f =
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 77fb996d376b..42d52c4f7140 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -711,7 +711,13 @@ in
           prevStage.patchelf
           # Many tarballs come with obsolete config.sub/config.guess that don't recognize aarch64.
           prevStage.updateAutotoolsGnuConfigScriptsHook
-        ];
+        ]
+        # Write the .note.nixos.ldcache resolution cache into every output's
+        # ELF files (read by the patched glibc, hence glibc hosts only; a musl
+        # bootstrap would pay the patchelf pass for notes no loader reads).
+        # Only in the final stdenv so the hook and its patchelf are built by
+        # the previous stage.
+        ++ lib.optionals (localSystem.libc == "glibc") [ prevStage.generateLdCacheHook ];
 
         cc = prevStage.gcc;
 
@@ -822,6 +828,10 @@ in
             prevStage.updateAutotoolsGnuConfigScriptsHook
             prevStage.updateAutotoolsGnuConfigScriptsHook.gnu_config
           ]
+          # The resolution-cache fixup hook (glibc hosts only, matching
+          # extraNativeBuildInputs above); the patchelf it runs is already in
+          # the closure via prevStage.patchelf.
+          ++ lib.optionals (localSystem.libc == "glibc") [ prevStage.generateLdCacheHook ]
           ++ [
             gcc-unwrapped.gmp
             gcc-unwrapped.libmpc
diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index 63e8e2b32aae..c72f7aa08826 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -244,6 +244,8 @@ in
 
   auto-patchelf-hook-preserve-origin = callPackage ./auto-patchelf-hook-preserve-origin { };
 
+  glibc-resolution-cache = callPackage ./glibc-resolution-cache { };
+
   # Accumulate all passthru.tests from arrayUtilities into a single attribute set.
   arrayUtilities = recurseIntoAttrs (
     concatMapAttrs (
diff --git a/pkgs/test/glibc-resolution-cache/default.nix b/pkgs/test/glibc-resolution-cache/default.nix
new file mode 100644
index 000000000000..a7a834d13034
--- /dev/null
+++ b/pkgs/test/glibc-resolution-cache/default.nix
@@ -0,0 +1,201 @@
+# End-to-end test of the glibc DT_NEEDED resolution cache (issue #481620).
+#
+# It exercises both halves of the feature exactly as they ship:
+#   * the default patchelf writes the .note.nixos.ldcache note, and
+#   * the default glibc (patched with ./ldcache.patch) reads it.
+#
+# Rather than hand-driving patchelf, this builds an ordinary stdenv package and
+# lets the standard fixup hooks -- including generate-ld-cache -- write the note
+# during the build, just like for every other package; the binary's interpreter
+# is the default (patched) loader. A second, identical package built with
+# `dontGenerateLDCache` is the no-note control.
+#
+# The program needs two libraries, libbar and libfoo, kept in separate RUNPATH
+# directories (dep/ before real/). libbar lives in dep/ and libfoo in real/, so
+# both directories survive RPATH shrinking (each holds a needed library) yet the
+# loader still genuinely probes dep/ for libfoo before finding it in real/. This
+# mirrors the real stat-storm: a long RUNPATH walked once per needed library.
+#
+# The patched loader must resolve libfoo straight from the note without probing
+# dep/; the control (no note) must still probe it; and LD_LIBRARY_PATH must
+# still override the cached path. A second fixture reintroduces a
+# runtime-dependent RUNPATH component (an empty entry, meaning the caller's
+# current directory) in postFixup, before generate-ld-cache writes the note; the
+# loader must ignore the exact cache entry in that case so normal RUNPATH
+# ordering still applies. Behaviour is observed via LD_DEBUG=libs, so no ptrace
+# is required in the build sandbox.
+#
+# A third fixture bakes a RUNPATH whose first directory does not exist while
+# the note is generated (the /run/opengl-driver/lib pattern): patchelf must
+# record it as a "?" search hint rather than drop it, so the loader still
+# probes it at run time. This test populates that directory afterwards with an
+# overriding libfoo and asserts the override wins over the note's exact real/
+# entry. The fixture relies on the sandbox build root being /build for both
+# the fixture build and this test, like the LD_DEBUG assumption above.
+
+{
+  lib,
+  stdenv,
+  runCommand,
+  binutils,
+  patchelf,
+}:
+
+let
+  # An ordinary stdenv build. Nothing here is specific to the cache: the note
+  # (when enabled) is written by the normal fixup hooks, and the interpreter is
+  # whatever the default stdenv uses.
+  mkProg =
+    { generateCache }:
+    stdenv.mkDerivation {
+      name = "ld-cache-${if generateCache then "cached" else "control"}";
+      dontUnpack = true;
+      dontGenerateLDCache = !generateCache;
+      nativeBuildInputs = [ patchelf ];
+      buildPhase = ''
+        runHook preBuild
+
+        mkdir -p $out/bin $out/lib/dep $out/lib/real $out/lib/over
+        printf '%s\n' 'int bar(void) { return 1; }' > bar.c
+        printf '%s\n' 'int foo(void) { return 7; }' > foo.c
+        printf '%s\n' 'int foo(void) { return 42; }' > foo_over.c
+        printf '%s\n' \
+          'extern int foo(void); extern int bar(void);' \
+          'int main(void) { return foo() + bar() - 1; }' > main.c
+        printf '%s\n' \
+          'extern int foo(void);' \
+          'int main(void) { return foo(); }' > main_foo.c
+
+        $CC -shared -fPIC -Wl,-soname,libbar.so.1 -o $out/lib/dep/libbar.so.1 bar.c
+        ln -s libbar.so.1 $out/lib/dep/libbar.so
+        $CC -shared -fPIC -Wl,-soname,libfoo.so.1 -o $out/lib/real/libfoo.so.1 foo.c
+        ln -s libfoo.so.1 $out/lib/real/libfoo.so
+        # Override copy returning 42, used to prove LD_LIBRARY_PATH still wins.
+        $CC -shared -fPIC -Wl,-soname,libfoo.so.1 -o $out/lib/over/libfoo.so.1 foo_over.c
+
+        # RUNPATH dep/ (libbar, no libfoo) precedes real/ (libfoo). Both survive
+        # RPATH shrinking, so the loader genuinely probes dep/ for libfoo first.
+        $CC main.c -o $out/bin/prog \
+          -L$out/lib/dep -lbar -L$out/lib/real -lfoo \
+          -Wl,--enable-new-dtags -Wl,-rpath,"$out/lib/dep:$out/lib/real"
+
+        $CC main_foo.c -o $out/bin/prog-cwd \
+          -L$out/lib/real -lfoo \
+          -Wl,--enable-new-dtags -Wl,-rpath,"$out/lib/real"
+
+        $CC main_foo.c -o $out/bin/prog-runtime \
+          -L$out/lib/real -lfoo \
+          -Wl,--enable-new-dtags -Wl,-rpath,"$out/lib/real"
+
+        runHook postBuild
+      '';
+      postFixup = ''
+        # Reintroduce an empty RUNPATH component after normal shrinkage but
+        # before generate-ld-cache runs from postFixupHooks. Without the glibc
+        # guard, the note's exact real/ entry bypasses this earlier runtime
+        # search path.
+        patchelf --set-rpath ":$out/lib/real" "$out/bin/prog-cwd"
+
+        # Prepend a directory that does not exist while the note is generated
+        # (RPATH shrinking would drop it from the link-time RUNPATH, hence the
+        # rewrite here). patchelf must record it as a "?" search hint; the
+        # outer test creates it under the shared sandbox build root /build and
+        # proves a library placed there at run time wins over the note's exact
+        # real/ entry.
+        patchelf --set-rpath "/build/ld-cache-runtime-libs:$out/lib/real" "$out/bin/prog-runtime"
+      '';
+    };
+
+  cached = mkProg { generateCache = true; };
+  control = mkProg { generateCache = false; };
+in
+runCommand "glibc-resolution-cache-test"
+  {
+    inherit cached control;
+    nativeBuildInputs = [ binutils ]; # readelf
+    meta = {
+      description = "End-to-end test of the glibc DT_NEEDED resolution cache note";
+      maintainers = with lib.maintainers; [ domenkozar ];
+      platforms = lib.platforms.linux;
+    };
+  }
+  ''
+    prog="$cached/bin/prog"
+    prog_cwd="$cached/bin/prog-cwd"
+    prog_nonote="$control/bin/prog"
+
+    echo "[test] the fixup hook wrote the note resolving libfoo.so.1 to real/"
+    readelf -p .note.nixos.ldcache "$prog" | grep -q "$cached/lib/real/libfoo.so.1"
+    readelf -p .note.nixos.ldcache "$prog_cwd" | grep -q "$cached/lib/real/libfoo.so.1"
+
+    echo "[test] the control binary has no note"
+    if readelf -p .note.nixos.ldcache "$prog_nonote" 2>/dev/null | grep -q libfoo; then
+      echo "  unexpected note in control binary" >&2
+      exit 1
+    fi
+
+    # Count the loader probing dep/ for libfoo (the dir that lacks it).
+    probes() { LD_DEBUG=libs "$1" 2>&1 >/dev/null | grep -cE 'trying file=.*/lib/dep/libfoo\.so\.1' || true; }
+
+    echo "[test] with the note, the loader does not probe dep/ for libfoo"
+    n=$(probes "$prog")
+    echo "  dep/ probes (note):    $n"
+    [ "$n" -eq 0 ]
+
+    echo "[test] LD_DEBUG names the note as the source (trying cached file=)"
+    # prog exits 7 by design; guard it or pipefail fails the pipeline.
+    { LD_DEBUG=libs "$prog" 2>&1 >/dev/null || true; } \
+      | grep -qF "trying cached file=$cached/lib/real/libfoo.so.1"
+
+    echo "[test] without the note, the same loader does probe it (control)"
+    c=$(probes "$prog_nonote")
+    echo "  dep/ probes (no note): $c"
+    [ "$c" -gt 0 ]
+
+    echo "[test] the program runs and resolves the real library (returns 7)"
+    rc=0
+    "$prog" || rc=$?
+    [ "$rc" -eq 7 ]
+
+    echo "[test] LD_LIBRARY_PATH still overrides the note (returns 42)"
+    rc=0
+    LD_LIBRARY_PATH="$cached/lib/over" "$prog" || rc=$?
+    [ "$rc" -eq 42 ]
+
+    echo "[test] the fixture keeps an empty (current directory) RUNPATH component"
+    if ! readelf -d "$prog_cwd" | grep RUNPATH | grep -qE '\[:|::|:]'; then
+      echo "  expected an empty RUNPATH component" >&2
+      exit 1
+    fi
+
+    echo "[test] an earlier current-directory RUNPATH component still wins"
+    cp "$cached/lib/over/libfoo.so.1" ./libfoo.so.1
+    rc=0
+    "$prog_cwd" || rc=$?
+    [ "$rc" -eq 42 ]
+
+    prog_runtime="$cached/bin/prog-runtime"
+
+    echo "[test] the note records the build-time-missing dir as a '?' search hint"
+    readelf -p .note.nixos.ldcache "$prog_runtime" | grep -qF "?/build/ld-cache-runtime-libs"
+
+    echo "[test] with the runtime dir still absent, the exact entry resolves (returns 7)"
+    rc=0
+    "$prog_runtime" || rc=$?
+    [ "$rc" -eq 7 ]
+
+    echo "[test] a dir populated after note generation wins over the exact entry (returns 42)"
+    mkdir -p /build/ld-cache-runtime-libs
+    cp "$cached/lib/over/libfoo.so.1" /build/ld-cache-runtime-libs/
+    rc=0
+    "$prog_runtime" || rc=$?
+    [ "$rc" -eq 42 ]
+
+    echo "[test] the control binary agrees (stock RUNPATH semantics, returns 42)"
+    rc=0
+    "$control/bin/prog-runtime" || rc=$?
+    [ "$rc" -eq 42 ]
+
+    echo "[test] PASS"
+    touch "$out"
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 748f61a2ba44..63b54bed6b05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -307,6 +307,22 @@ with pkgs;
     meta.license = lib.licenses.mit;
   } ../build-support/setup-hooks/update-autotools-gnu-config-scripts.sh;
 
+  # Fixup hook (added to the final stdenv) that writes the .note.nixos.ldcache
+  # resolution cache into every output's ELF files; the patched glibc reads it.
+  # It runs the default patchelf, which carries `--build-resolution-cache` as of
+  # 0.19.0.
+  generateLdCacheHook =
+    makeSetupHook
+      {
+        name = "generate-ld-cache-hook";
+        __structuredAttrs = true;
+      }
+      (
+        replaceVars ../build-support/setup-hooks/generate-ld-cache.sh {
+          patchelf = "${patchelf}/bin/patchelf";
+        }
+      );
+
   buildEnv = callPackage ../build-support/buildenv { }; # not actually a package
 
   buildFHSEnv = buildFHSEnvBubblewrap;
