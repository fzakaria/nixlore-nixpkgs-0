From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearcoleco: init at 1.6.6
Date: Tue, 30 Jun 2026 07:23:17 +0000
Message-ID: <536911.patch.9c4fd2079041@nixpkgs.nixlore.dev>
In-Reply-To: <536911@nixpkgs.nixlore.dev>
References: <536911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536911/commits/9c4fd20790418c85a5d7959af6cd1e3c88fbdf5f
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 +++
 .../emulators/libretro/cores/gearcoleco.nix   | 34 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 41 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/gearcoleco.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/gearcoleco.nix b/pkgs/applications/emulators/libretro/cores/gearcoleco.nix
new file mode 100644
index 000000000000..2a9fe53024f4
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/gearcoleco.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+}:
+
+mkLibretroCore {
+  core = "gearcoleco";
+  version = "1.6.6";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Gearcoleco";
+    tag = "1.6.6";
+    hash = "sha256-4zxHejYWlmVpeLxlTpbYSA34ICUBjiEXrH0WyWygdj8=";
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
+    description = "ColecoVision emulator core for libretro";
+    homepage = "https://github.com/drhelius/Gearcoleco";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..a31d50dbff43 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -82,6 +82,8 @@ lib.makeScope newScope (self: {
 
   genesis-plus-gx = self.callPackage ./cores/genesis-plus-gx.nix { };
 
+  gearcoleco = self.callPackage ./cores/gearcoleco.nix { };
+
   gpsp = self.callPackage ./cores/gpsp.nix { };
 
   gw = self.callPackage ./cores/gw.nix { };
