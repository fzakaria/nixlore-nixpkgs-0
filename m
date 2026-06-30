From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.m2000: init at 0-unstable-2026-03-31
Date: Tue, 30 Jun 2026 08:31:31 +0000
Message-ID: <536948.patch.8e767925e193@nixpkgs.nixlore.dev>
In-Reply-To: <536948@nixpkgs.nixlore.dev>
References: <536948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536948/commits/8e767925e1936358162e7b61513f0dafefa10a05
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../emulators/libretro/cores/m2000.nix        | 26 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/m2000.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/m2000.nix b/pkgs/applications/emulators/libretro/cores/m2000.nix
new file mode 100644
index 000000000000..f479d23949fc
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/m2000.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "m2000";
+  version = "0-unstable-2026-03-31";
+
+  src = fetchFromGitHub {
+    owner = "p2000t";
+    repo = "M2000";
+    rev = "60e12fe9ee07f024b5a0d569ddf6ad8efbffcd4b";
+    hash = "sha256-MnqeoQJ/JWdQ7VjuxLVliK65bnWwAc5slqNzr8visTU=";
+  };
+
+  sourceRoot = "source/src/libretro";
+  makefile = "Makefile";
+
+  meta = {
+    description = "Philips P2000T emulator core for libretro";
+    homepage = "https://github.com/p2000t/M2000";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..3e86a3e41a63 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -104,6 +104,8 @@ lib.makeScope newScope (self: {
 
   mame2016 = self.callPackage ./cores/mame2016.nix { };
 
+  m2000 = self.callPackage ./cores/m2000.nix { };
+
   melonds = self.callPackage ./cores/melonds.nix { };
 
   melondsds = self.callPackage ./cores/melondsds.nix { };
