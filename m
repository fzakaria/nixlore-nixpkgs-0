From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.jaxe: init at 0-unstable-2026-04-02
Date: Tue, 30 Jun 2026 08:31:23 +0000
Message-ID: <536946.patch.97eed6a30d2b@nixpkgs.nixlore.dev>
In-Reply-To: <536946@nixpkgs.nixlore.dev>
References: <536946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536946/commits/97eed6a30d2b81b3aa8cfe9ceeb9691276792c3e
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../emulators/libretro/cores/jaxe.nix         | 24 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/jaxe.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/jaxe.nix b/pkgs/applications/emulators/libretro/cores/jaxe.nix
new file mode 100644
index 000000000000..996e6a6d222d
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/jaxe.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "jaxe";
+  version = "0-unstable-2026-04-02";
+
+  src = fetchFromGitHub {
+    owner = "kurtjd";
+    repo = "jaxe";
+    rev = "581befc5d7273abc20ea1b137744f414aa70592c";
+    hash = "sha256-jJPg4qRxraz9wycAiWNgwXXZMF2qG8hQv7Bfexkwyqs=";
+    fetchSubmodules = true;
+  };
+
+  meta = {
+    description = "CHIP-8, S-CHIP, and XO-CHIP emulator core for libretro";
+    homepage = "https://github.com/kurtjd/jaxe";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..778b3fb687b3 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -90,6 +90,8 @@ lib.makeScope newScope (self: {
 
   hatari = self.callPackage ./cores/hatari.nix { };
 
+  jaxe = self.callPackage ./cores/jaxe.nix { };
+
   mame = self.callPackage ./cores/mame.nix { };
 
   mame2000 = self.callPackage ./cores/mame2000.nix { };
