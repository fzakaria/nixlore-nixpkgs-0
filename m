From: "ppenguin" <hieronymusv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wemeet: fix aarch64 load failure on 16K-page kernels
Date: Thu, 24 Sep 2026 13:10:27 +0000
Message-ID: <566506.patch.ddcd3b24c803@nixpkgs.nixlore.dev>
In-Reply-To: <566506@nixpkgs.nixlore.dev>
References: <566506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566506/commits/ddcd3b24c8032e1e1d1a832eb19c9ab651399cc6
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vendor arm64 libs (libImSDK.so etc.) ship 4K-aligned PT_LOAD segments.
glibc's ld.so checks alignment against the runtime page size, not
p_align, so they fail on any 16K-page aarch64 kernel (Apple
Silicon/Asahi; Android 15+ on many devices) with:

  error while loading shared libraries: libImSDK.so:
  ELF load command address/offset not page-aligned

Reproduces on the pristine vendor binary, before autoPatchelfHook
touches it. patchelf cannot fix it: it only aligns segments it
adds/grows, never the object's pre-existing ones.

Add elf-16k-align-fix.py: realigns PT_LOAD segments by inserting
padding before misaligned ones, without touching p_vaddr, so
relocations stay correct. Runs via postFixupHooks (after
autoPatchelfHook, since its own appended segment can itself end up
misaligned), aarch64-linux only.

Tested on Apple Silicon (Asahi, 16K pages): before the fix, wemeet
fails immediately with the error above; after, `wemeet` starts
through to Qt/X11 init.

Assisted-by: Claude Code (claude-sonnet-5)
Co-Authored-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/by-name/we/wemeet/elf-16k-align-fix.py | 95 +++++++++++++++++++++
 pkgs/by-name/we/wemeet/package.nix          | 31 ++++++-
 2 files changed, 122 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/we/wemeet/elf-16k-align-fix.py

diff --git a/pkgs/by-name/we/wemeet/elf-16k-align-fix.py b/pkgs/by-name/we/wemeet/elf-16k-align-fix.py
new file mode 100644
index 000000000000..524f3506ded1
--- /dev/null
+++ b/pkgs/by-name/we/wemeet/elf-16k-align-fix.py
@@ -0,0 +1,95 @@
+# Realigns ELF64 PT_LOAD segments so (p_vaddr - p_offset) % PAGE_SIZE == 0
+# by inserting padding before misaligned segments. p_vaddr is never
+# touched, so relocations stay correct.
+#
+# Fixes glibc's "ELF load command address/offset not page-aligned"
+# (elf/dl-load.c): the check is against the runtime page size, not
+# p_align, so a 4K-assuming binary fails on a larger-page-size kernel
+# (Apple Silicon/Asahi: 16K; Android 15+: 16K on many devices). patchelf
+# can't fix this -- it only aligns segments it adds itself.
+import struct
+import sys
+
+PAGE_SIZE = 65536  # safe for 4K, 16K and 64K page kernels alike
+PT_LOAD = 1
+
+
+def fix(path):
+    with open(path, "rb") as f:
+        data = bytearray(f.read())
+
+    if len(data) < 64 or data[:4] != b"\x7fELF" or data[4] != 2 or data[5] != 1:
+        return False  # not ELF64 LE
+
+    e_phoff, = struct.unpack_from("<Q", data, 0x20)
+    e_shoff, = struct.unpack_from("<Q", data, 0x28)
+    e_phentsize, e_phnum = struct.unpack_from("<HH", data, 0x36)
+    e_shentsize, e_shnum = struct.unpack_from("<HH", data, 0x3A)
+
+    if e_phoff == 0 or e_phnum == 0:
+        return False
+
+    phdrs = []
+    for i in range(e_phnum):
+        off = e_phoff + i * e_phentsize
+        p_type, _flags, p_offset, p_vaddr, _paddr, p_filesz, _memsz, _align = (
+            struct.unpack_from("<IIQQQQQQ", data, off)
+        )
+        phdrs.append({"hdr_off": off, "type": p_type, "offset": p_offset, "vaddr": p_vaddr, "filesz": p_filesz})
+
+    # Single forward pass over PT_LOADs in offset order: each segment is
+    # checked against where it will actually land once earlier insertions
+    # have shifted it forward, not its pristine offset.
+    insertions = []  # (original_offset, pad_len)
+    cumulative = 0
+    for ph in sorted((p for p in phdrs if p["type"] == PT_LOAD), key=lambda p: p["offset"]):
+        effective_off = ph["offset"] + cumulative
+        rem = (ph["vaddr"] - effective_off) % PAGE_SIZE
+        if rem != 0:
+            insertions.append((ph["offset"], rem))
+            cumulative += rem
+
+    if not insertions:
+        return False
+
+    # Insertion points must land exactly on a PT_LOAD boundary, never inside
+    # one (other segment types like TLS/GNU_RELRO/DYNAMIC are views into a
+    # LOAD's data and legitimately share its offset range).
+    for off, _pad in insertions:
+        for ph in phdrs:
+            if ph["type"] == PT_LOAD and ph["offset"] < off < ph["offset"] + ph["filesz"]:
+                raise ValueError(f"insertion point 0x{off:x} falls inside segment at 0x{ph['offset']:x}")
+
+    # Apply highest-offset-first so earlier insertion points stay valid
+    # indices into the still-growing bytearray.
+    for off, pad in sorted(insertions, key=lambda t: -t[0]):
+        data[off:off] = b"\x00" * pad
+
+    def shift_for(orig_off):
+        return sum(pad for off, pad in insertions if off <= orig_off)
+
+    for ph in phdrs:
+        new_hdr_off = ph["hdr_off"] + shift_for(ph["hdr_off"])
+        new_p_offset = ph["offset"] + shift_for(ph["offset"])
+        struct.pack_into("<Q", data, new_hdr_off + 8, new_p_offset)
+
+    if e_shoff and e_shnum:
+        for i in range(e_shnum):
+            hdr_off = e_shoff + i * e_shentsize
+            new_hdr_off = hdr_off + shift_for(hdr_off)
+            sh_offset, = struct.unpack_from("<Q", data, new_hdr_off + 0x18)
+            struct.pack_into("<Q", data, new_hdr_off + 0x18, sh_offset + shift_for(sh_offset))
+        struct.pack_into("<Q", data, 0x28, e_shoff + shift_for(e_shoff))
+
+    with open(path, "wb") as f:
+        f.write(data)
+    return True
+
+
+if __name__ == "__main__":
+    for p in sys.argv[1:]:
+        try:
+            if fix(p):
+                print(f"elf-16k-align-fix: realigned {p}")
+        except ValueError as e:
+            print(f"elf-16k-align-fix: SKIP {p}: {e}", file=sys.stderr)
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 227c72f898e9..0b3cf0fa425a 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -5,6 +5,7 @@
   dpkg,
   autoPatchelfHook,
   makeWrapper,
+  python3,
   nss,
   libxtst,
   libxrandr,
@@ -236,6 +237,7 @@ stdenv.mkDerivation {
     dpkg
     autoPatchelfHook
     makeWrapper
+    python3
   ];
 
   buildInputs = [
@@ -302,9 +304,7 @@ stdenv.mkDerivation {
       # cmp rdi, 0 -> cmp r12, 0, at co_jump_to_link to address coroutine context resume issue
       echo -ne '\x49\x83\xfc\x00' | dd of=$out/app/wemeet/lib/libwemeet_base.so bs=1 seek=$((0x94c833)) conv=notrunc
     '';
-    aarch64-linux = ''
-      # I don't know if aarch64-linux version needs similar patch, I don't have aarch64 device.
-    '';
+    aarch64-linux = "";
   };
 
   # set LP_NUM_THREADS limit the number of cores used by rendering
@@ -338,7 +338,30 @@ stdenv.mkDerivation {
         ${lib.concatStringsSep " " commonWrapperArgs}
       makeWrapper $out/app/wemeet/bin/wemeetapp $out/bin/wemeet-xwayland \
         ${lib.concatStringsSep " " xwaylandWrapperArgs}
-    '';
+    ''
+    + selectSystem {
+      x86_64-linux = "";
+      aarch64-linux = ''
+        # Vendor arm64 libs (libImSDK.so, others once autoPatchelfHook grows
+        # their dynamic section) have 4K-aligned PT_LOAD segments; glibc
+        # checks alignment against the runtime page size, not p_align, so
+        # they fail to load on 16K-page kernels (Apple Silicon/Asahi;
+        # Android 15+ on many devices) with "ELF load command
+        # address/offset not page-aligned". patchelf can't fix this -- it
+        # only aligns segments it adds itself. Must run after
+        # autoPatchelfHook (postFixupHooks, not plain postFixup, which runs
+        # before it), since autoPatchelf's own appended segment can also
+        # end up misaligned.
+        postFixupHooks+=(fixWemeetElfPageAlignment)
+        fixWemeetElfPageAlignment() {
+          find "$out" -type f -print0 | while IFS= read -r -d "" f; do
+            if head -c4 "$f" | grep -q $'\x7fELF'; then
+              ${python3.interpreter} ${./elf-16k-align-fix.py} "$f"
+            fi
+          done
+        }
+      '';
+    };
 
   meta = {
     description = "Tencent Video Conferencing";
