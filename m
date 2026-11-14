From: =?utf-8?q?Cl=C3=A9ment_Songis?= <5clemans585@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refind: fix SetMem() calls with gnu-efi >= 3.0.18
Date: Sat, 14 Nov 2026 19:03:08 +0000
Message-ID: <588305.patch.ca9cb9494162@nixpkgs.nixlore.dev>
In-Reply-To: <588305@nixpkgs.nixlore.dev>
References: <588305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588305/commits/ca9cb949416208384d569249d861bd9f0e33968f
X-GitHub-Login: clement-songis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnu-efi 3.0.18 made its SetMem() an EFIAPI function, i.e. ms_abi on
x86_64, but rEFInd only defines EFIAPI as ms_abi for TianoCore builds.
In our gnu-efi build it calls SetMem() with the SysV ABI, so the
function reads Size from the register holding Value (0) and clears
nothing.

The most visible effect is `showtools`: the default tool list is never
cleared, so the configured tools are written over its first entries
and the remaining defaults are still shown after them. Volume UUIDs and
nanojpeg's memset are hit too.

Apply Gentoo's patch, which routes these calls through gBS->SetMem(),
the way upstream already handles CopyMem().

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../0003-fix-gnu-efi-3.0.18-setmem.patch      | 77 +++++++++++++++++++
 pkgs/by-name/re/refind/package.nix            |  9 +++
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch

diff --git a/pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch b/pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch
new file mode 100644
index 000000000000..b5d9d2692883
--- /dev/null
+++ b/pkgs/by-name/re/refind/0003-fix-gnu-efi-3.0.18-setmem.patch
@@ -0,0 +1,77 @@
+The same commit from gnu-efi that changed CopyMem in a way that broke refind also changed SetMem.
+This patch attempts to fix it in the same way upstream fixed CopyMem.
+
+The commit: https://sourceforge.net/p/gnu-efi/code/ci/deb8a7f267d96299b9aa41300539f617db54c2a9/
+The bug: https://bugs.gentoo.org/934474
+
+--- a/gptsync/gptsync.c
++++ b/gptsync/gptsync.c
+@@ -164,7 +164,7 @@ static UINTN write_mbr(VOID)
+     }
+     if (!have_bootcode) {
+         // no boot code found in the MBR, add the syslinux MBR code
+-        SetMem(sector, MBR_BOOTCODE_SIZE, 0);
++        refit_call3_wrapper(gBS->SetMem, sector, MBR_BOOTCODE_SIZE, 0);
+         refit_call3_wrapper(gBS->CopyMem, sector, syslinux_mbr, SYSLINUX_MBR_SIZE);
+     }
+ 
+--- a/libeg/lodepng_xtra.c
++++ b/libeg/lodepng_xtra.c
+@@ -87,7 +87,7 @@ int MyStrlen(const char *InString) {
+ } // int MyStrlen()
+ 
+ VOID *MyMemSet(VOID *s, int c, size_t n) {
+-    SetMem(s, c, n);
++    MySetMem(s, c, n);
+     return s;
+ }
+ 
+--- a/refind/config.c
++++ b/refind/config.c
+@@ -667,7 +667,7 @@ VOID ReadConfig(CHAR16 *FileName)
+             HandleStrings(TokenList, TokenCount, &(GlobalConfig.DriverDirs));
+ 
+         } else if (MyStriCmp(TokenList[0], L"showtools")) {
+-            SetMem(GlobalConfig.ShowTools, NUM_TOOLS * sizeof(UINTN), 0);
++            MySetMem(GlobalConfig.ShowTools, NUM_TOOLS * sizeof(UINTN), 0);
+             GlobalConfig.HiddenTags = FALSE;
+             for (i = 1; (i < TokenCount) && (i < NUM_TOOLS); i++) {
+                 FlagName = TokenList[i];
+--- a/refind/launch_legacy.c
++++ b/refind/launch_legacy.c
+@@ -114,7 +114,7 @@ static EFI_STATUS ActivateMbrPartition(IN EFI_BLOCK_IO *BlockIO, IN UINTN Partit
+     }
+     if (!HaveBootCode) {
+         // no boot code found in the MBR, add the syslinux MBR code
+-        SetMem(SectorBuffer, MBR_BOOTCODE_SIZE, 0);
++        MySetMem(SectorBuffer, MBR_BOOTCODE_SIZE, 0);
+         MyCopyMem(SectorBuffer, syslinux_mbr, SYSLINUX_MBR_SIZE);
+     }
+ 
+--- a/refind/lib.c
++++ b/refind/lib.c
+@@ -651,7 +651,7 @@ static VOID SetFilesystemData(IN UINT8 *Buffer, IN UINTN BufferSize, IN OUT REFI
+ 
+     LOG(2, LOG_LINE_NORMAL, L"Identifying filesystem types....");
+     if ((Buffer != NULL) && (Volume != NULL)) {
+-        SetMem(&(Volume->VolUuid), sizeof(EFI_GUID), 0);
++        MySetMem(&(Volume->VolUuid), sizeof(EFI_GUID), 0);
+         Volume->FSType = FS_TYPE_UNKNOWN;
+ 
+         if (BufferSize >= (1024 + 100)) {
+--- a/refind/lib.h
++++ b/refind/lib.h
+@@ -133,10 +133,13 @@ VOID MyFreePool(IN OUT VOID *Pointer);
+ 
+ // When using GNU-EFI, call the EFI's built-in gBS->CopyMem() function, because
+ // GNU-EFI 3.0.18 changed its CopyMem() definition in a way that broke rEFInd.
++// Same for SetMem
+ #ifdef __MAKEWITH_GNUEFI
+ #define MyCopyMem(Dest, Src, len) refit_call3_wrapper(gBS->CopyMem, Dest, Src, len)
++#define MySetMem(Dest, Src, len) refit_call3_wrapper(gBS->SetMem, Dest, Src, len)
+ #else
+ #define MyCopyMem(Dest, Src, len) CopyMem(Dest, Src, len)
++#define MySetMem(Dest, Src, len) SetMem(Dest, Src, len)
+ #endif
+ 
+ BOOLEAN EjectMedia(VOID);
diff --git a/pkgs/by-name/re/refind/package.nix b/pkgs/by-name/re/refind/package.nix
index 893b87c66cbf..05ab010105c0 100644
--- a/pkgs/by-name/re/refind/package.nix
+++ b/pkgs/by-name/re/refind/package.nix
@@ -68,6 +68,15 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/refind/-/raw/0.14.2-2/gnu-efi-4-compat.patch";
       hash = "sha256-F37fCfVhLJBQB8HnNYMN4lSA/+wfuRKUgkT8PBSdkOs=";
     })
+    # gnu-efi >= 3.0.18 makes SetMem() EFIAPI (ms_abi on x86_64), but rEFInd
+    # calls it with the SysV ABI when built with gnu-efi, so it gets a size of 0
+    # and clears nothing: e.g. `showtools` appends the default tools instead of
+    # replacing them. Route these calls through gBS->SetMem(), as upstream
+    # already does for CopyMem().
+    # Vendored from Gentoo, whose gitweb is not reliable enough to fetch from:
+    # https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-boot/refind/files/refind-0.14.2-fix-gnu-efi-3.0.18.patch?id=7cea90df5543b29b629b40e12235e3cc864bc698
+    # https://bugs.gentoo.org/934474
+    ./0003-fix-gnu-efi-3.0.18-setmem.patch
   ];
 
   nativeBuildInputs = [
