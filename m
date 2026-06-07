From: "jay" <jay@zerojay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.px68k: init at 0-unstable-2026-04-20
Date: Sun, 07 Jun 2026 23:38:28 +0000
Message-ID: <529325.patch.d6227bbbf08c@nixpkgs.nixlore.dev>
In-Reply-To: <529325@nixpkgs.nixlore.dev>
References: <529325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529325/commits/d6227bbbf08c28fb0989ba657f19ce547324112c
X-GitHub-Login: brokenglasszero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libretro.px86k: Update pkgs/applications/emulators/libretro/cores/px86k.nix

Co-authored-by: Acid Bong <acidbong@tilde.club>

libretro.px68k: Fixed incorrect file naming issue.
---
 .../emulators/libretro/cores/px68k.nix        | 24 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/px68k.nix

diff --git a/pkgs/applications/emulators/libretro/cores/px68k.nix b/pkgs/applications/emulators/libretro/cores/px68k.nix
new file mode 100644
index 000000000000..f96a4475effa
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/px68k.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "px68k";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "px68k-libretro";
+    rev = "45dfd4005434d1199b01fb74a5371ec9bc513164";
+    hash = "sha256-LA+m+BROJ1bm2v9YgLkEmfLYW0gF9/jOu/Sr7kze8gY=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Portable SHARP X68000 Emulator for Libretro";
+    homepage = "https://github.com/libretro/px68k-libretro";
+    license = lib.licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..58d62b92f829 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -155,6 +155,8 @@ lib.makeScope newScope (self: {
 
   puae2021 = self.callPackage ./cores/puae2021.nix { };
 
+  px68k = self.callPackage ./cores/px68k.nix { };
+
   quicknes = self.callPackage ./cores/quicknes.nix { };
 
   same_cdi = self.callPackage ./cores/same_cdi.nix { }; # the name is not a typo
