From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@cachix.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] glibc: harden the resolution-cache reader
Date: Fri, 26 Jun 2026 16:51:59 +0000
Message-ID: <535735.patch.96d38a2a84bc@nixpkgs.nixlore.dev>
In-Reply-To: <535735@nixpkgs.nixlore.dev>
References: <535735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535735/commits/96d38a2a84bc8188220caf03b2a737cab578b35b
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three fixes from review of the note reader, none of which change the
happy path:

  * An exact "=<path>" entry was opened with open_verify alone, skipping
    the __RTLD_SECURE && __libc_enable_secure S_ISUID check that
    open_path applies.  A setuid program resolving a bare LD_PRELOAD or
    LD_AUDIT name that also appears in its own cache could therefore
    preload a non-setuid DSO out of its RUNPATH.  Apply open_path's check
    verbatim, including the errno = ENOENT it leaves behind, so a
    rejected file falls through to the normal search.  The "?<dir>"
    branch needs nothing: it goes through open_path, which already
    carries the check.

  * The note walk clamped p_align below four but accepted any larger
    value.  A non-power-of-two alignment (an all-ones p_align, say) can
    overflow the ALIGN_UP inside ELF_NOTE_NEXT_OFFSET to zero, leaving
    the cursor unmoved and hanging the loader.  Reject non-powers-of-two
    and replace the pointer walk with an offset walk that bounds every
    addition by the bytes remaining in the segment before performing it.
    Each step now advances by at least sizeof (ElfW(Nhdr)), so the loop
    terminates on any input, and the descriptor is in bounds by
    construction, which lets the redundant desc_off checks go.

  * The RUNPATH stability predicate accepted any absolute directory.
    patchelf emits no "?" hint for a directory that exists at note
    generation time but does not hold the soname, so if such a directory
    is mutable and gains the library later, the loader would open the
    cached "=" path from further down the RUNPATH and silently break
    first-match order.  Require every component to live in /nix/store.

The last one trades coverage for safety: a binary carrying any non-store
RUNPATH component, notably the /run/opengl-driver/lib that
addDriverRunpath adds, now declines the cache wholesale even though
patchelf recorded that component correctly as a "?" hint.  Moving the
immutability policy into patchelf (emit a hint for every non-store
absolute directory, resolved or not) would let this predicate go back to
rejecting only empty and relative components, which is the narrower
statement of what is actually runtime-dependent.

Assisted-by: Claude Code (Claude Opus 5)
Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 .../development/libraries/glibc/ldcache.patch | 108 ++++++++++++------
 1 file changed, 71 insertions(+), 37 deletions(-)

diff --git a/pkgs/development/libraries/glibc/ldcache.patch b/pkgs/development/libraries/glibc/ldcache.patch
index 7899dba925f3..3c1cb85a2882 100644
--- a/pkgs/development/libraries/glibc/ldcache.patch
+++ b/pkgs/development/libraries/glibc/ldcache.patch
@@ -2,7 +2,7 @@ diff --git a/elf/dl-load.c b/elf/dl-load.c
 index 00b9da9e..8fb0c2fa 100644
 --- a/elf/dl-load.c
 +++ b/elf/dl-load.c
-@@ -1920,6 +1920,202 @@ _dl_lookup_map (Lmid_t nsid, const char *name)
+@@ -1920,6 +1920,220 @@ _dl_lookup_map (Lmid_t nsid, const char *name)
    return NULL;
  }
  
@@ -58,34 +58,52 @@ index 00b9da9e..8fb0c2fa 100644
 +      if (!covered)
 +        continue;
 +
-+      /* Walk the notes exactly like _dl_process_pt_gnu_property: bound the
-+         header read with (note + 1) - start < size, and advance with
-+         ELF_NOTE_NEXT_OFFSET using the segment's own p_align.  A walk with a
-+         fixed alignment desyncs on segments whose p_align differs (e.g. an
-+         8-byte-aligned .note.gnu.property) and can then run off the mapping.  */
-+      const ElfW(Nhdr) *note = (const void *) (phdr->p_vaddr + loader->l_addr);
++      /* Walk using the segment's own p_align.  A fixed alignment desyncs on
++         segments whose p_align differs (e.g. an 8-byte-aligned
++         .note.gnu.property).  Validate every offset before using it: unlike
++         the property-note reader, this parser can encounter arbitrary notes,
++         including malformed values that would overflow ALIGN_UP.  */
++      const char *notes = (const void *) (phdr->p_vaddr + loader->l_addr);
 +      const ElfW(Addr) size = phdr->p_memsz;
 +      ElfW(Addr) align = phdr->p_align;
-+      /* Notes are at least 4-byte aligned; guard a bogus p_align so the
-+         ALIGN_UP inside ELF_NOTE_NEXT_OFFSET cannot misbehave.  */
++      /* ELF permits zero or one to mean no alignment constraint.  Notes
++         themselves are at least 4-byte aligned.  All other values must be
++         powers of two for the offset calculations below.  */
 +      if (align < 4)
 +        align = 4;
-+      const ElfW(Addr) start = (ElfW(Addr)) note;
++      else if (!powerof2 (align))
++        continue;
 +
-+      while ((ElfW(Addr)) (note + 1) - start < size)
++      ElfW(Addr) offset = 0;
++      while (offset <= size && sizeof (ElfW(Nhdr)) <= size - offset)
 +        {
++          const ElfW(Nhdr) *note = (const void *) (notes + offset);
++          const ElfW(Addr) remaining = size - offset;
++
++          /* Compute both aligned ends without overflowing.  The padding
++             expression is safe because ALIGN is a validated power of two;
++             every addition is first bounded by REMAINING.  */
++          ElfW(Addr) desc_off = sizeof *note;
++          if (note->n_namesz > remaining - desc_off)
++            break;
++          desc_off += note->n_namesz;
++          ElfW(Addr) padding = (-desc_off) & (align - 1);
++          if (padding > remaining - desc_off)
++            break;
++          desc_off += padding;
++          if (note->n_descsz > remaining - desc_off)
++            break;
++          ElfW(Addr) next_off = desc_off + note->n_descsz;
++
 +          /* Bound the name read against the segment before memcmp: a
 +             truncated final note could otherwise claim a 6-byte name that
 +             runs past the mapping.  && short-circuits, so the memcmp only
 +             runs once the 6 bytes are known to be in bounds.  */
 +          if (note->n_namesz == sizeof ELF_NOTE_NIXOS
 +              && note->n_type == NT_NIXOS_LD_CACHE
-+              && (ElfW(Addr)) ((const char *) (note + 1) + note->n_namesz)
-+                   - start <= size
 +              && memcmp (note + 1, ELF_NOTE_NIXOS, sizeof ELF_NOTE_NIXOS) == 0)
 +            {
-+              const char *desc = (const char *) note
-+                                 + ELF_NOTE_DESC_OFFSET (note->n_namesz, align);
++              const char *desc = (const char *) note + desc_off;
 +              /* The descriptor must lie within the segment and end with two
 +                 NUL bytes; a conforming descriptor always does (the final
 +                 path-list's terminator plus the end-of-sequence NUL).
@@ -99,27 +117,24 @@ index 00b9da9e..8fb0c2fa 100644
 +                 Nothing stricter is needed: the minimal descriptor "\0\0"
 +                 reads as an empty sequence, every lookup misses, and the
 +                 object falls back to the normal search, exactly as if the
-+                 note were absent or rejected here.  Compare via the
-+                 subtraction desc_off rather than
-+                 "desc + n_descsz <= start + size": on a 32-bit target
-+                 ElfW(Addr) is only 32 bits, and adding the untrusted
-+                 n_descsz straight to a pointer can wrap back into range,
-+                 defeating an address-comparison bound.  desc_off itself
-+                 cannot overflow: desc was derived from note, which the loop
-+                 above already established lies at or after start.  */
-+              const ElfW(Addr) desc_off = (ElfW(Addr)) desc - start;
++                 note were absent or rejected here.  The bounds above use
++                 offsets rather than "desc + n_descsz <= notes + size": on
++                 a 32-bit target ElfW(Addr) is only 32 bits, and adding the
++                 untrusted size straight to a pointer can wrap into range.  */
 +              if (note->n_descsz >= 2
-+                  && desc_off <= size
-+                  && note->n_descsz <= size - desc_off
 +                  && desc[note->n_descsz - 2] == '\0'
 +                  && desc[note->n_descsz - 1] == '\0')
 +                return desc;
 +              return (const char *) -1;
 +            }
 +
-+          note = ((const void *) note
-+                  + ELF_NOTE_NEXT_OFFSET (note->n_namesz, note->n_descsz,
-+                                          align));
++          padding = (-next_off) & (align - 1);
++          if (padding > remaining - next_off)
++            break;
++          next_off += padding;
++          if (next_off == 0)
++            break;
++          offset += next_off;
 +        }
 +    }
 +
@@ -165,9 +180,10 @@ index 00b9da9e..8fb0c2fa 100644
 +}
 +
 +/* Return true if LOADER's RUNPATH is stable enough for the resolution cache
-+   to replace the normal directory walk.  Empty and relative RUNPATH
-+   components are runtime-dependent because they are resolved against the
-+   caller's current directory; a recorded later hit must not bypass them.
++   to replace the normal directory walk.  Only directories in the immutable
++   Nix store qualify.  Empty, relative, and other absolute components can
++   resolve differently at run time; a recorded later hit must not bypass
++   them merely because the directory existed when the note was generated.
 +   The verdict is a pure function of the object's RUNPATH, so it is computed
 +   once and cached on the link map: re-deriving it later would wrongly flip
 +   to unstable after open_path marks a fully-nonexistent l_runpath_dirs dead
@@ -190,7 +206,9 @@ index 00b9da9e..8fb0c2fa 100644
 +            for (struct r_search_path_elem **dirs
 +                   = loader->l_runpath_dirs.dirs;
 +                 *dirs != NULL; ++dirs)
-+              if ((*dirs)->dirnamelen == 0 || (*dirs)->dirname[0] != '/')
++              if ((*dirs)->dirnamelen < sizeof "/nix/store/"
++                  || memcmp ((*dirs)->dirname, "/nix/store/",
++                             sizeof "/nix/store/" - 1) != 0)
 +                {
 +                  stable = -1;
 +                  break;
@@ -205,7 +223,7 @@ index 00b9da9e..8fb0c2fa 100644
  /* Map in the shared object file NAME.  */
  
  struct link_map *
-@@ -1930,6 +2126,7 @@ _dl_map_new_object (struct link_map *loader, const char *name,
+@@ -1930,6 +2144,7 @@ _dl_map_new_object (struct link_map *loader, const char *name,
    const char *origname = NULL;
    char *realname;
    char *name_copy;
@@ -213,7 +231,7 @@ index 00b9da9e..8fb0c2fa 100644
    struct link_map *l;
    struct filebuf fb;
  
-@@ -2030,6 +2227,76 @@ _dl_map_new_object (struct link_map *loader, const char *name,
+@@ -2030,6 +2245,92 @@ _dl_map_new_object (struct link_map *loader, const char *name,
  			loader ?: GL(dl_ns)[LM_ID_BASE]._ns_loaded,
  			LA_SER_LIBPATH, &found_other_class);
  
@@ -272,6 +290,22 @@ index 00b9da9e..8fb0c2fa 100644
 +                                        loader ?: GL(dl_ns)[nsid]._ns_loaded,
 +                                        LA_SER_RUNPATH, mode,
 +                                        &found_other_class, false);
++                      if (fd != -1
++                          && __glibc_unlikely (mode & __RTLD_SECURE)
++                          && __libc_enable_secure)
++                        {
++                          /* Match open_path's additional validation for bare
++                             secure LD_PRELOAD/LD_AUDIT names.  An exact hint
++                             must not bypass the S_ISUID requirement.  */
++                          struct __stat64_t64 st;
++                          if (__fstat64_time64 (fd, &st) != 0
++                              || (st.st_mode & S_ISUID) == 0)
++                            {
++                              __close_nocancel (fd);
++                              fd = -1;
++                              errno = ENOENT;
++                            }
++                        }
 +                      if (fd != -1)
 +                        {
 +                          realname = __strdup (buf + 1);
@@ -332,8 +366,8 @@ index 41e5e54a..cef48898 100644
 +       (NT_NIXOS_LD_CACHE), or (const char *) -1 once known to be absent.  */
 +    const char *l_nixos_resolve_cache;
 +
-+    /* Whether this object's DT_RUNPATH is free of runtime-dependent
-+       components, so the resolution note may replace the directory walk:
++    /* Whether this object's DT_RUNPATH contains only immutable Nix store
++       directories, so the resolution note may replace the directory walk:
 +       0 = not yet determined, 1 = stable, -1 = unstable.  Cached because
 +       the verdict must survive open_path later marking a fully-nonexistent
 +       l_runpath_dirs dead with (void *) -1.  */
