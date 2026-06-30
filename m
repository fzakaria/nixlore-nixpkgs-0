From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.freechaf: init at 0-unstable-2026-04-20
Date: Tue, 30 Jun 2026 08:31:21 +0000
Message-ID: <536945.patch.42745bb6d1f1@nixpkgs.nixlore.dev>
In-Reply-To: <536945@nixpkgs.nixlore.dev>
References: <536945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536945/commits/42745bb6d1f10e767256c28b948f4fae44a7527c
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../emulators/libretro/cores/freechaf.nix     | 26 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/freechaf.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/freechaf.nix b/pkgs/applications/emulators/libretro/cores/freechaf.nix
new file mode 100644
index 000000000000..25e6bbf3325d
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/freechaf.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "freechaf";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "FreeChaF";
+    rev = "76c7a84f1f7e80f3e6f2bba96fe100cb24e99124";
+    hash = "sha256-gLmDO2yzZbdcD82IUT6NWR0umUExtBqnAK+ltBxGPiM=";
+    fetchSubmodules = true;
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Fairchild Channel F emulator core for libretro";
+    homepage = "https://github.com/libretro/FreeChaF";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..15d43d18f3b7 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -74,6 +74,8 @@ lib.makeScope newScope (self: {
 
   fmsx = self.callPackage ./cores/fmsx.nix { };
 
+  freechaf = self.callPackage ./cores/freechaf.nix { };
+
   freeintv = self.callPackage ./cores/freeintv.nix { };
 
   fuse = self.callPackage ./cores/fuse.nix { };
