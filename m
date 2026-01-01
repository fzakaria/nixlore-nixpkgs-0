From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.mupen64plus: fix build with GCC 15
Date: Thu, 01 Jan 2026 15:30:04 +0000
Message-ID: <475921.patch.669a73f7e60f@nixpkgs.nixlore.dev>
In-Reply-To: <475921@nixpkgs.nixlore.dev>
References: <475921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475921/commits/669a73f7e60f032791beed52322c77add214d57e
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/mupen64plus.nix        |  2 ++
 .../libretro/cores/patches/mupen64plus-gcc-15.patch | 13 +++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/patches/mupen64plus-gcc-15.patch

diff --git a/pkgs/applications/emulators/libretro/cores/mupen64plus.nix b/pkgs/applications/emulators/libretro/cores/mupen64plus.nix
index b7d77967bde7..ab1231313be8 100644
--- a/pkgs/applications/emulators/libretro/cores/mupen64plus.nix
+++ b/pkgs/applications/emulators/libretro/cores/mupen64plus.nix
@@ -39,6 +39,8 @@ mkLibretroCore {
       url = "https://github.com/libretro/mupen64plus-libretro-nx/commit/3c3e7fbc70b8f533c09c964cf468ba5e8d61351c.patch?full_index=1";
       hash = "sha256-PCJLNYhhccnWLcnPaHL6tz+5qdjogJRYfzZIh3r+Vlk=";
     })
+    # Fix for GCC 15. See https://github.com/libretro/GLideN64/pull/1.
+    ./patches/mupen64plus-gcc-15.patch
   ];
 
   extraNativeBuildInputs = [
diff --git a/pkgs/applications/emulators/libretro/cores/patches/mupen64plus-gcc-15.patch b/pkgs/applications/emulators/libretro/cores/patches/mupen64plus-gcc-15.patch
new file mode 100644
index 000000000000..e34aec434506
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/patches/mupen64plus-gcc-15.patch
@@ -0,0 +1,13 @@
+diff --git a/GLideN64/src/GLideNHQ/TxHiResLoader.h b/GLideN64/src/GLideNHQ/TxHiResLoader.h
+index 4c13651..f887c78 100644
+--- a/GLideN64/src/GLideNHQ/TxHiResLoader.h
++++ b/GLideN64/src/GLideNHQ/TxHiResLoader.h
+@@ -13,6 +13,8 @@
+ #define CORRECTFILENAME(str)
+ #endif /* OS_WINDOWS */
+ 
++#include <cstdint>
++
+ #include "TxCache.h"
+ #include "TxQuantize.h"
+ #include "TxImage.h"
