From: "jay" <jay@zerojay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] px68k: init at 0-unstable-2026-04-20
Date: Sun, 07 Jun 2026 13:33:58 +0000
Message-ID: <529133.patch.683ddbe3b152@nixpkgs.nixlore.dev>
In-Reply-To: <529133@nixpkgs.nixlore.dev>
References: <529133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529133/commits/683ddbe3b15246d209749f2b6d6a9d44b3b4990f
X-GitHub-Login: brokenglasszero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/px68k.nix        | 24 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/px68k.nix

diff --git a/pkgs/applications/emulators/libretro/cores/px68k.nix b/pkgs/applications/emulators/libretro/cores/px68k.nix
new file mode 100644
index 000000000000..25be000f9a9a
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
+    license = lib.licenses.gpl2;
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
