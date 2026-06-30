From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pd777: init at 0-unstable-2026-06-19
Date: Tue, 30 Jun 2026 08:31:33 +0000
Message-ID: <536949.patch.c2e2a5ab73d1@nixpkgs.nixlore.dev>
In-Reply-To: <536949@nixpkgs.nixlore.dev>
References: <536949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536949/commits/c2e2a5ab73d1f6c429607e4f54d92016916312ab
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 +++
 .../emulators/libretro/cores/pd777.nix        | 32 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/pd777.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/pd777.nix b/pkgs/applications/emulators/libretro/cores/pd777.nix
new file mode 100644
index 000000000000..99c2c7b4d4ad
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/pd777.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "pd777";
+  version = "0-unstable-2026-06-19";
+
+  src = fetchFromGitHub {
+    owner = "mittonk";
+    repo = "PD777";
+    rev = "118c8f893073f2e59eba6eb9fd1dd34d36318605";
+    hash = "sha256-j52fWDJ5V0+9IsFT2lhdrkNWe/oaUrGUsLiki84CRXM=";
+  };
+
+  sourceRoot = "source/source/libretro";
+
+  extraNativeBuildInputs = [ gitMinimal ];
+
+  postPatch = ''
+    chmod -R u+w ..
+  '';
+
+  meta = {
+    description = "Epoch Cassette Vision emulator core for libretro";
+    homepage = "https://github.com/mittonk/PD777";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..050cdf59f8d3 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -134,6 +134,8 @@ lib.makeScope newScope (self: {
 
   parallel-n64 = self.callPackage ./cores/parallel-n64.nix { };
 
+  pd777 = self.callPackage ./cores/pd777.nix { };
+
   pcsx2 = self.callPackage ./cores/pcsx2.nix { };
 
   pcsx-rearmed = self.callPackage ./cores/pcsx-rearmed.nix { };
