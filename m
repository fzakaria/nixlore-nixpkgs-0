From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bk: init at 0-unstable-2026-04-20
Date: Tue, 26 May 2026 15:17:15 +0000
Message-ID: <524482.patch.15d6c75700bc@nixpkgs.nixlore.dev>
In-Reply-To: <524482@nixpkgs.nixlore.dev>
References: <524482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524482/commits/15d6c75700bcb4a1640cdee7ddb7e671e65cd42a
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/bk.nix           | 22 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/bk.nix

diff --git a/pkgs/applications/emulators/libretro/cores/bk.nix b/pkgs/applications/emulators/libretro/cores/bk.nix
new file mode 100644
index 000000000000..56a80dcdc357
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/bk.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "bk";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "bk-emulator";
+    rev = "fe64da42ee463c1b2f4d0566e4d0f7a9667506f6";
+    hash = "sha256-eRAG2KYc7+b25rZw/cJ/o7RTuumqR1Cr1afh/A0TgkY=";
+  };
+
+  meta = {
+    description = "BK-0010/0011/Terak 8510a emulator";
+    homepage = "https://github.com/libretro/bk-emulator";
+    license = lib.licenses.free;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index e4925f538cc7..76c75301e6b3 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -38,6 +38,8 @@ lib.makeScope newScope (self: {
 
   bluemsx = self.callPackage ./cores/bluemsx.nix { };
 
+  bk = self.callPackage ./cores/bk.nix { };
+
   bsnes = self.callPackage ./cores/bsnes.nix { };
 
   bsnes-hd = self.callPackage ./cores/bsnes-hd.nix { };
