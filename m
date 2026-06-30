From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearsystem: init at 3.4.1
Date: Tue, 30 Jun 2026 07:23:42 +0000
Message-ID: <536914.patch.1628f75e2530@nixpkgs.nixlore.dev>
In-Reply-To: <536914@nixpkgs.nixlore.dev>
References: <536914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536914/commits/1628f75e25307808ac68484d723e11fd8f948714
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 +++
 .../emulators/libretro/cores/gearsystem.nix   | 34 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/gearsystem.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/gearsystem.nix b/pkgs/applications/emulators/libretro/cores/gearsystem.nix
new file mode 100644
index 000000000000..9a20e6ff830d
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/gearsystem.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+}:
+
+mkLibretroCore {
+  core = "gearsystem";
+  version = "3.4.1";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "gearsystem";
+    tag = "gearsystem-3.4.1";
+    hash = "sha256-o7vSSrMimbOL0BMi9GtgGsYD0wTJTaq4kWuD3yEDcZM=";
+  };
+
+  sourceRoot = "source/platforms/libretro";
+  makefile = "Makefile";
+
+  extraNativeBuildInputs = [ gitMinimal ];
+
+  postPatch = ''
+    chmod -R u+w ../..
+  '';
+
+  meta = {
+    description = "Sega Master System, Game Gear, and SG-1000 emulator core for libretro";
+    homepage = "https://github.com/drhelius/gearsystem";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..a645a4292e8d 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -82,6 +82,8 @@ lib.makeScope newScope (self: {
 
   genesis-plus-gx = self.callPackage ./cores/genesis-plus-gx.nix { };
 
+  gearsystem = self.callPackage ./cores/gearsystem.nix { };
+
   gpsp = self.callPackage ./cores/gpsp.nix { };
 
   gw = self.callPackage ./cores/gw.nix { };
