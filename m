From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.jollycv: init at 0-unstable-2026-04-02
Date: Tue, 30 Jun 2026 08:31:27 +0000
Message-ID: <536947.patch.28fbfcb74164@nixpkgs.nixlore.dev>
In-Reply-To: <536947@nixpkgs.nixlore.dev>
References: <536947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536947/commits/28fbfcb74164ddd71874c22b1ca19ed4bd6af1f0
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 +++
 .../emulators/libretro/cores/jollycv.nix      | 36 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/jollycv.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/jollycv.nix b/pkgs/applications/emulators/libretro/cores/jollycv.nix
new file mode 100644
index 000000000000..5c515b56aa01
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/jollycv.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "jollycv";
+  version = "0-unstable-2026-04-02";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "jollycv";
+    rev = "9ceb88e4370b2e04a597b03a9ffe4551c899d6c2";
+    hash = "sha256-r0qqv6MipTJecCxxrSs0ptNT0hsWrdwuzdbyZQ5U1jU=";
+  };
+
+  sourceRoot = "source/libretro";
+  makefile = "Makefile";
+
+  extraNativeBuildInputs = [ gitMinimal ];
+
+  postPatch = ''
+    chmod -R u+w ..
+  '';
+
+  meta = {
+    description = "ColecoVision, CreatiVision, and My Vision emulator core for libretro";
+    homepage = "https://github.com/libretro/jollycv";
+    license = with lib.licenses; [
+      bsd3
+      mit
+    ];
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..b81130aac7d1 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -90,6 +90,8 @@ lib.makeScope newScope (self: {
 
   hatari = self.callPackage ./cores/hatari.nix { };
 
+  jollycv = self.callPackage ./cores/jollycv.nix { };
+
   mame = self.callPackage ./cores/mame.nix { };
 
   mame2000 = self.callPackage ./cores/mame2000.nix { };
