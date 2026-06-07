From: "jay" <jay@zerojay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.potator: init at 0-unstable-2026-06-04
Date: Sun, 07 Jun 2026 23:17:05 +0000
Message-ID: <529315.patch.e2694cd891d6@nixpkgs.nixlore.dev>
In-Reply-To: <529315@nixpkgs.nixlore.dev>
References: <529315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529315/commits/e2694cd891d623eda6a443cd360213cec486c48b
X-GitHub-Login: brokenglasszero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/potator.nix      | 25 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/potator.nix

diff --git a/pkgs/applications/emulators/libretro/cores/potator.nix b/pkgs/applications/emulators/libretro/cores/potator.nix
new file mode 100644
index 000000000000..65509015dbfc
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/potator.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "potator";
+  version = "0-unstable-2026-06-04";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "potator";
+    rev = "227c5f6f3ce74d32e9002ce24c1420288559a860";
+    hash = "sha256-XJMwvzWfgKn594ILO5RHyGA8nxegz+qBI8DHOMSHRWw=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd platform/libretro";
+
+  meta = {
+    description = "A Watara Supervision Emulator based on Normmatt version";
+    homepage = "https://github.com/libretro/potator";
+    license = lib.licenses.unlicense;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..743f102be564 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -145,6 +145,8 @@ lib.makeScope newScope (self: {
 
   play = self.callPackage ./cores/play.nix { };
 
+  potator = self.callPackage ./cores/potator.nix { };
+
   ppsspp = self.callPackage ./cores/ppsspp.nix { };
 
   prboom = self.callPackage ./cores/prboom.nix { };
