From: "Nidhish Chauhan" <solemnsquire@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pocketcdg: init at 0-unstable-2026-04-20
Date: Wed, 27 May 2026 17:43:42 +0000
Message-ID: <524941.patch.9ccffdf1541a@nixpkgs.nixlore.dev>
In-Reply-To: <524941@nixpkgs.nixlore.dev>
References: <524941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524941/commits/9ccffdf1541a6c11d8b2ea68c775affb09b45512
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/pocketcdg.nix    | 24 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/pocketcdg.nix

diff --git a/pkgs/applications/emulators/libretro/cores/pocketcdg.nix b/pkgs/applications/emulators/libretro/cores/pocketcdg.nix
new file mode 100644
index 000000000000..936427a4fb41
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/pocketcdg.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "pocketcdg";
+  version = "0-unstalble-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "libretro-pocketcdg";
+    rev = "cdcd460d9a01ff2e8d61f650b554812f39ec530a";
+    hash = "sha256-0XlO5IjgWVY728B6f+D6RcmnEyPGl84Flm1Ioxdt5kY=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "PocketCDG libretro port";
+    homepage = "https://github.com/libretro/libretro-pocketcdg";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index e4925f538cc7..ec7d0e95a856 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -141,6 +141,8 @@ lib.makeScope newScope (self: {
 
   play = self.callPackage ./cores/play.nix { };
 
+  pocketcdg = self.callPackage ./cores/pocketcdg.nix { };
+
   ppsspp = self.callPackage ./cores/ppsspp.nix { };
 
   prboom = self.callPackage ./cores/prboom.nix { };
