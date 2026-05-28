From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gme: init at 0-unstable-2026-04-20
Date: Thu, 28 May 2026 06:38:49 +0000
Message-ID: <525119.patch.00da3c58a998@nixpkgs.nixlore.dev>
In-Reply-To: <525119@nixpkgs.nixlore.dev>
References: <525119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525119/commits/00da3c58a9986d64b614b6b5ccbc9e3b925b0162
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/gme.nix          | 24 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/gme.nix

diff --git a/pkgs/applications/emulators/libretro/cores/gme.nix b/pkgs/applications/emulators/libretro/cores/gme.nix
new file mode 100644
index 000000000000..cdd1f397eaec
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/gme.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "gme";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-gme";
+    rev = "818629a9fbb9f99bd9c585395318834ae5c6434e";
+    hash = "sha256-+96uM0j0EG2mN52gpK26d12bTbvSj90rntg7+3LdX5A=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Port of blargg's Game_Music_Emu library";
+    homepage = "https://github.com/libretro/libretro-gme";
+    license = lib.licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index e4925f538cc7..c910d0fb7917 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -82,6 +82,8 @@ lib.makeScope newScope (self: {
 
   genesis-plus-gx = self.callPackage ./cores/genesis-plus-gx.nix { };
 
+  gme = self.callPackage ./cores/gme.nix { };
+
   gpsp = self.callPackage ./cores/gpsp.nix { };
 
   gw = self.callPackage ./cores/gw.nix { };
