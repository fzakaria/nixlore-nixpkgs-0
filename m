From: "tjswysqh-afk" <225861314+tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refind: check for NULL after pool allocations
Date: Sun, 22 Nov 2026 08:19:32 +0000
Message-ID: <591635.patch.e3f64b504b55@nixpkgs.nixlore.dev>
In-Reply-To: <591635@nixpkgs.nixlore.dev>
References: <591635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591635/commits/e3f64b504b55d8be5059ed9124ea65f9318e790c
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: MiniMax MiniMax-M3.1-Flash
Assisted-by: Grok grok-4.7
---
 .../0004-check-pool-allocation-failure.patch  | 52 +++++++++++++++++++
 pkgs/by-name/re/refind/package.nix            |  7 +++
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/re/refind/0004-check-pool-allocation-failure.patch

diff --git a/pkgs/by-name/re/refind/0004-check-pool-allocation-failure.patch b/pkgs/by-name/re/refind/0004-check-pool-allocation-failure.patch
new file mode 100644
index 000000000000..0d3607d4ac5a
--- /dev/null
+++ b/pkgs/by-name/re/refind/0004-check-pool-allocation-failure.patch
@@ -0,0 +1,52 @@
+diff --git a/refind/lib.c b/refind/lib.c
+index 7a9f28e..a446b62 100644
+--- a/refind/lib.c
++++ b/refind/lib.c
+@@ -531,13 +531,31 @@ VOID AddListElement(IN OUT VOID ***ListPtr, IN OUT UINTN *ElementCount, IN VOID
+     UINTN AllocateCount;
+ 
+     if ((*ElementCount & 15) == 0) {
++        VOID *OldList = *ListPtr;
+         AllocateCount = *ElementCount + 16;
+         if (*ElementCount == 0) {
+             *ListPtr = AllocatePool(sizeof(VOID *) * AllocateCount);
+             LOG(2, LOG_LINE_NORMAL, L"Allocating memory in AddListElement()");
+         } else {
+             LOG(2, LOG_LINE_NORMAL, L"Reallocating memory in AddListElement(); *ElementCount is %ld", *ElementCount);
+-            *ListPtr = EfiReallocatePool(*ListPtr, sizeof(VOID *) * (*ElementCount), sizeof(VOID *) * AllocateCount);
++            // Do not use EfiReallocatePool() here: it frees the old list even
++            // when the allocation fails, so the existing list could not be
++            // preserved. Allocate the new list first and free the old one only
++            // after its contents have been copied over.
++            *ListPtr = AllocatePool(sizeof(VOID *) * AllocateCount);
++            if (*ListPtr != NULL) {
++                MyCopyMem(*ListPtr, OldList, sizeof(VOID *) * (*ElementCount));
++                MyFreePool(OldList);
++            }
++        }
++        if (*ListPtr == NULL) {
++            // The pool is exhausted or too fragmented to grow the list. Keep
++            // the existing list intact and drop the new element instead of
++            // dereferencing NULL, which would hard-crash the firmware before
++            // the first frame has been drawn.
++            *ListPtr = OldList;
++            LOG(1, LOG_LINE_NORMAL, L"ERROR: Pool allocation failed in AddListElement(); dropping new element");
++            return;
+         }
+     }
+     (*ListPtr)[*ElementCount] = NewElement;
+@@ -1477,6 +1495,14 @@ EFI_STATUS DirNextEntry(IN EFI_FILE_PROTOCOL *Directory, IN OUT EFI_FILE_INFO **
+                     LastBufferSize, BufferSize);
+             }
+             Buffer = EfiReallocatePool(Buffer, LastBufferSize, BufferSize);
++            if (Buffer == NULL) {
++                // The reallocation failed and the old buffer has already been
++                // freed by EfiReallocatePool(). Abort this directory read
++                // instead of handing NULL to Directory->Read() on the next
++                // iteration, which would crash the firmware.
++                Status = EFI_OUT_OF_RESOURCES;
++                break;
++            }
+             LastBufferSize = BufferSize;
+         }
+         if (EFI_ERROR(Status)) {
diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
index 05ab010105c0..551f0d87329e 100644
--- a/pkgs/by-name/re/refind/package.nix
+++ b/pkgs/by-name/re/refind/package.nix
@@ -77,6 +77,13 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-boot/refind/files/refind-0.14.2-fix-gnu-efi-3.0.18.patch?id=7cea90df5543b29b629b40e12235e3cc864bc698
     # https://bugs.gentoo.org/934474
     ./0003-fix-gnu-efi-3.0.18-setmem.patch
+
+    # AddListElement() and DirNextEntry() dereference the result of a pool
+    # allocation without checking it for NULL. When the firmware's pool is
+    # exhausted or too fragmented, this dereferences NULL and hard-crashes
+    # the firmware before the first frame has been drawn. Add the missing
+    # NULL checks on the failure paths.
+    ./0004-check-pool-allocation-failure.patch
   ];
 
   nativeBuildInputs = [
