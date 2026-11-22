From: "tjswysqh-afk" <tjswysqh-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] refind: check for NULL after pool allocations
Date: Sun, 22 Nov 2026 08:19:31 +0000
Message-ID: <591635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591635
X-GitHub-Login: tjswysqh-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

`AddListElement()` and `DirNextEntry()` in rEFInd's `refind/lib.c` use the result of a
pool allocation without checking it for `NULL`:

```c
*ListPtr = EfiReallocatePool(*ListPtr, sizeof(VOID *) * (*ElementCount), sizeof(VOID *) * AllocateCount);
...
(*ListPtr)[*ElementCount] = NewElement;
```

and

```c
Buffer = EfiReallocatePool(Buffer, LastBufferSize, BufferSize);
...
Status = refit_call3_wrapper(Directory->Read, Directory, &BufferSize, Buffer);
```

When the firmware's pool is exhausted or too fragmented to satisfy the request, both
allocations return `NULL` and the firmware dereferences it. On the machine this was
observed on, `refind.log` shows the pool allocation failing repeatedly, and rEFInd
then hard-crashes before the first frame has been drawn.

Upstream has not fixed this: the same unchecked code is still present in the current
rEFInd git tree (`refind/lib.c`, `AddListElement()` and `DirNextEntry()`), so the
checks have to be carried in nixpkgs for now.

## Fix

Add the missing `NULL` checks on the failure paths only:

* `AddListElement()` keeps the existing list intact and drops the new element
  instead of writing through `NULL`. The list is grown with `AllocatePool()` plus
  `MyCopyMem()` instead of `EfiReallocatePool()`, because `EfiReallocatePool()` frees
  the old list even when the allocation fails -- restoring the old pointer would
  leave a dangling pointer behind and turn the crash into a use-after-free / double
  free.
* `DirNextEntry()` aborts the directory read with `EFI_OUT_OF_RESOURCES` instead of
  handing `NULL` to `Directory->Read()` on the next iteration. The caller
  (`DirIterNext()`) already handles an error status by stopping the iteration.

No diagnostics, no unrelated changes.

## Notes

* The patch is vendored in the package as
  `pkgs/by-name/re/refind/0004-check-pool-allocation-failure.patch`, following the
  existing practice of carrying upstream fixes as in-tree patch files (see
  `0002-preserve-dates.patch`, which was picked up from a SourceForge merge
  request).
* Verified with `nix build -f . refind` on nixpkgs master: the package builds, and
  the new log message is present in the resulting `refind_x64.efi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591635
base-commit: 283fc86099a2fea154b05cc6430690688f4d69d4
