From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msi-ec: 0-unstable-2025-09-17 -> 0-unstable-2026-03-13
Date: Fri, 13 Mar 2026 10:35:11 +0000
Message-ID: <499521.patch.e1dca387c47d@nixpkgs.nixlore.dev>
In-Reply-To: <499521@nixpkgs.nixlore.dev>
References: <499521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499521/commits/e1dca387c47d6bb82fd563ee1ba89bb1e438c8f3
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/msi-ec/default.nix            | 6 +++---
 pkgs/os-specific/linux/msi-ec/patches/makefile.patch | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
index 81d2930a622d..75318760b0db 100644
--- a/pkgs/os-specific/linux/msi-ec/default.nix
+++ b/pkgs/os-specific/linux/msi-ec/default.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation {
   pname = "msi-ec-kmods";
-  version = "0-unstable-2025-09-17";
+  version = "0-unstable-2026-03-13";
 
   src = fetchFromGitHub {
     owner = "BeardOverflow";
     repo = "msi-ec";
-    rev = "ed92e2eb0005ab815f5492c8cb02495289263738";
-    hash = "sha256-9jynXUvSZT2smyciK8GqojC/4MtxtqfQvJcf5RgPXKY=";
+    rev = "11c8a31039ec08695308d0cb99a312129352ff89";
+    hash = "sha256-2XcSp293S+JljIO9DKPLx75V2JyBzlbrv0utSBRzuik=";
   };
 
   dontMakeSourcesWritable = false;
diff --git a/pkgs/os-specific/linux/msi-ec/patches/makefile.patch b/pkgs/os-specific/linux/msi-ec/patches/makefile.patch
index c54a649efe27..841f27adbbfe 100644
--- a/pkgs/os-specific/linux/msi-ec/patches/makefile.patch
+++ b/pkgs/os-specific/linux/msi-ec/patches/makefile.patch
@@ -3,9 +3,9 @@ index 9e598ea..0776132 100644
 --- a/Makefile
 +++ b/Makefile
 @@ -1,6 +1,7 @@
- VERSION         := 0.12
  DKMS_ROOT_PATH  := /usr/src/msi_ec-$(VERSION)
  KERNELRELEASE ?= $(shell uname -r)
+ KMOD_DIR        := /lib/modules/$(KERNELRELEASE)/updates/drivers/platform/x86
 +KERNELDIR ?= /lib/modules/$(KERNELRELEASE)/build/
  
  ccflags-y := -std=gnu11 -Wno-declaration-after-statement
