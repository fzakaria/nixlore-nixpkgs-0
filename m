From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.emuscv: init at 0-unstable-2026-06-20
Date: Tue, 30 Jun 2026 08:31:18 +0000
Message-ID: <536944.patch.86b0c89ebb18@nixpkgs.nixlore.dev>
In-Reply-To: <536944@nixpkgs.nixlore.dev>
References: <536944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536944/commits/86b0c89ebb189ed900eacea8d84a91bf6f0aaae0
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 ++++
 .../emulators/libretro/cores/emuscv.nix       | 28 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/emuscv.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/emuscv.nix b/pkgs/applications/emulators/libretro/cores/emuscv.nix
new file mode 100644
index 000000000000..fb107efe4218
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/emuscv.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitLab,
+  mkLibretroCore,
+  SDL2,
+}:
+mkLibretroCore {
+  core = "emuscv";
+  version = "0-unstable-2026-06-20";
+
+  src = fetchFromGitLab {
+    owner = "MaaaX-EPOCH84";
+    repo = "libretro-emuscv";
+    rev = "9c94f7c7fc9906133092ba1cf2adb8f4354236fb";
+    hash = "sha256-dY5rePjFPWljyqvJox2yTEkV2nsT9IDcT4ViT0HF9dE=";
+  };
+
+  extraBuildInputs = [ SDL2 ];
+  extraNativeBuildInputs = [ SDL2 ];
+  buildFlags = [ "build-all" ];
+
+  meta = {
+    description = "Epoch/Yeno Super Cassette Vision emulator core for libretro";
+    homepage = "https://gitlab.com/MaaaX-EPOCH84/libretro-emuscv";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..0cb4aa5338aa 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -64,6 +64,8 @@ lib.makeScope newScope (self: {
 
   eightyone = self.callPackage ./cores/eightyone.nix { };
 
+  emuscv = self.callPackage ./cores/emuscv.nix { };
+
   fbalpha2012 = self.callPackage ./cores/fbalpha2012.nix { };
 
   fbneo = self.callPackage ./cores/fbneo.nix { };
