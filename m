From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tyrquake: init at 0-unstable-2026-05-19
Date: Wed, 27 May 2026 17:22:37 +0000
Message-ID: <524934.patch.06a9e3d745e1@nixpkgs.nixlore.dev>
In-Reply-To: <524934@nixpkgs.nixlore.dev>
References: <524934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524934/commits/06a9e3d745e1db3e2c2ea48d2cd56a68b600fce5
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/tyrquake.nix     | 24 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/tyrquake.nix

diff --git a/pkgs/applications/emulators/libretro/cores/tyrquake.nix b/pkgs/applications/emulators/libretro/cores/tyrquake.nix
new file mode 100644
index 000000000000..b1b3e41b7295
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/tyrquake.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "tyrquake";
+  version = "0-unstalble-2026-05-19";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "tyrquake";
+    rev = "5c09044ee01770610fbeafaceeb1d49453b6bf4f";
+    hash = "sha256-mnITyEGvjLuOFKwzeoCUYg1KxEbWSbVUuldRqfRbYrQ=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Libretro port of Tyrquake which is a Quake 1 engine";
+    homepage = "https://github.com/libretro/tyrquake";
+    license = lib.licenses.gpl2Only;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index e4925f538cc7..936c6bb90319 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -185,6 +185,8 @@ lib.makeScope newScope (self: {
 
   twenty-fortyeight = self.callPackage ./cores/twenty-fortyeight.nix { };
 
+  tyrquake = self.callPackage ./cores/tyrquake.nix { };
+
   vba-m = self.callPackage ./cores/vba-m.nix { };
 
   vba-next = self.callPackage ./cores/vba-next.nix { };
