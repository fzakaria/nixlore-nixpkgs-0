From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.x1: init at 0-unstable-2026-04-20
Date: Tue, 30 Jun 2026 08:31:41 +0000
Message-ID: <536952.patch.a6123bb57370@nixpkgs.nixlore.dev>
In-Reply-To: <536952@nixpkgs.nixlore.dev>
References: <536952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536952/commits/a6123bb57370c69e5f0d137a77abea36f4c6859b
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../emulators/libretro/cores/x1.nix           | 29 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/x1.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/x1.nix b/pkgs/applications/emulators/libretro/cores/x1.nix
new file mode 100644
index 000000000000..bf0119b7e8e4
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/x1.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "x1";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "xmil-libretro";
+    rev = "3e7960a433c3bca820f8b8f5511a2b92bd666829";
+    hash = "sha256-a7Od60evOUk+PierbNRUeRXi0LFDhCSuW9izJ0wmzMY=";
+  };
+
+  sourceRoot = "source/libretro";
+
+  postPatch = ''
+    chmod -R u+w ..
+  '';
+
+  meta = {
+    description = "Sharp X1 emulator core for libretro";
+    homepage = "https://github.com/libretro/xmil-libretro";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..9a7757845426 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -217,5 +217,7 @@ lib.makeScope newScope (self: {
 
   virtualjaguar = self.callPackage ./cores/virtualjaguar.nix { };
 
+  x1 = self.callPackage ./cores/x1.nix { };
+
   yabause = self.callPackage ./cores/yabause.nix { };
 })
