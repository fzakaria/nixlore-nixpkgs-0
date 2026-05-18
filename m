From: "Fergus Collins" <git@ferguscollins.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro: add melonds-ds core
Date: Mon, 18 May 2026 01:51:40 +0000
Message-ID: <521417.patch.6525d34ee3b6@nixpkgs.nixlore.dev>
In-Reply-To: <521417@nixpkgs.nixlore.dev>
References: <521417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521417/commits/6525d34ee3b6b6eb0875a10a78730862f297fe0c
X-GitHub-Login: ferguscollins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this core supersedes melonds which is now deprecated

see below libretro docs for information on the new core:

https://github.com/libretro/docs/blob/master/docs/library/melonds_ds.md
---
 .../emulators/libretro/cores/melonds-ds.nix   | 36 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/melonds-ds.nix

diff --git a/pkgs/applications/emulators/libretro/cores/melonds-ds.nix b/pkgs/applications/emulators/libretro/cores/melonds-ds.nix
new file mode 100644
index 000000000000..008418e38783
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/melonds-ds.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  mkLibretroCore,
+  libGLU,
+  libGL,
+  git,
+}:
+mkLibretroCore {
+  core = "melonds-ds";
+  version = "0-unstable-2026-03-03";
+
+  src = fetchFromGitHub {
+    owner = "JesseTG";
+    repo = "melonds-ds";
+    rev = "bac0256dc6a8736c5a228f57c562257e45fd49f3";
+    hash = "sha256-EeXYibPV9BPazC/i5UqXEd4BKlIZbNbPNgpsoo4ws7k=";
+  };
+
+  extraBuildInputs = [
+    libGLU
+    libGL
+  ];
+
+  extraNativeBuildInputs = [
+    cmake
+    git
+  ];
+
+  meta = {
+    description = "Enhanced remake of the melonDS core for libretro";
+    homepage = "https://github.com/JesseTG/melonds-ds";
+    license = lib.licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index e4925f538cc7..e911c70ed192 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -106,6 +106,8 @@ lib.makeScope newScope (self: {
 
   melonds = self.callPackage ./cores/melonds.nix { };
 
+  melonds-ds = self.callPackage ./cores/melonds-ds.nix { };
+
   mesen = self.callPackage ./cores/mesen.nix { };
 
   mesen-s = self.callPackage ./cores/mesen-s.nix { };
