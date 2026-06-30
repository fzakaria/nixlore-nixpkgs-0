From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.theodore: init at 0-unstable-2026-04-03
Date: Tue, 30 Jun 2026 08:31:39 +0000
Message-ID: <536951.patch.23cd9e33a3c1@nixpkgs.nixlore.dev>
In-Reply-To: <536951@nixpkgs.nixlore.dev>
References: <536951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536951/commits/23cd9e33a3c1628125bfcabc3577a04786d8fda3
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../emulators/libretro/cores/theodore.nix     | 25 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/theodore.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cde90b19938c..73a7b0af2db6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14026,6 +14026,11 @@
     githubId = 6544084;
     name = "Kai Harries";
   };
+  kaistarkk = {
+    github = "KaiStarkk";
+    githubId = 1722064;
+    name = "KaiStarkk";
+  };
   kalbasit = {
     email = "wael.nasreddine@gmail.com";
     matrix = "@kalbasit:matrix.org";
diff --git a/pkgs/applications/emulators/libretro/cores/theodore.nix b/pkgs/applications/emulators/libretro/cores/theodore.nix
new file mode 100644
index 000000000000..37a2636edf2d
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/theodore.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "theodore";
+  version = "0-unstable-2026-04-03";
+
+  src = fetchFromGitHub {
+    owner = "Zlika";
+    repo = "theodore";
+    rev = "121ae2513d3ee29f0aaf765a64dc086d57e7a4c7";
+    hash = "sha256-dEBjoxtX59J4pHMbLLlcJTh/R0458B9XkfvYHSGX89Q=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Thomson MO/TO emulator core for libretro";
+    homepage = "https://github.com/Zlika/theodore";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..3d18ea8b148d 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -183,6 +183,8 @@ lib.makeScope newScope (self: {
 
   tgbdual = self.callPackage ./cores/tgbdual.nix { };
 
+  theodore = self.callPackage ./cores/theodore.nix { };
+
   thepowdertoy = self.callPackage ./cores/thepowdertoy.nix { };
 
   tic80 = self.callPackage ./cores/tic80.nix { };
