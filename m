From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.sameduck: init at 0-unstable-2026-04-20
Date: Tue, 30 Jun 2026 08:31:36 +0000
Message-ID: <536950.patch.82f7b23b1f1d@nixpkgs.nixlore.dev>
In-Reply-To: <536950@nixpkgs.nixlore.dev>
References: <536950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536950/commits/82f7b23b1f1d8bb15e56dad03c4d9961653e5de2
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 maintainers/maintainer-list.nix               |  5 +++
 .../emulators/libretro/cores/sameduck.nix     | 35 +++++++++++++++++++
 .../emulators/libretro/default.nix            |  2 ++
 3 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/emulators/libretro/cores/sameduck.nix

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
diff --git a/pkgs/applications/emulators/libretro/cores/sameduck.nix b/pkgs/applications/emulators/libretro/cores/sameduck.nix
new file mode 100644
index 000000000000..a65c3c3d1463
--- /dev/null
+++ b/pkgs/applications/emulators/libretro/cores/sameduck.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "sameduck";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "sameduck";
+    rev = "f0286ee9d6c44950d9a442463ffdb1ff014a5d5b";
+    hash = "sha256-R7nay5yuxTlxbVbI0UYnzpQvPXwMJt+8hCnC90/dkR0=";
+  };
+
+  sourceRoot = "source/libretro";
+  makefile = "Makefile";
+
+  extraNativeBuildInputs = [ gitMinimal ];
+
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail 'MKDIR := $(shell which mkdir)' 'MKDIR := mkdir'
+    chmod -R u+w ..
+  '';
+
+  meta = {
+    description = "Mega Duck emulator core for libretro";
+    homepage = "https://github.com/libretro/sameduck";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/applications/emulators/libretro/default.nix b/pkgs/applications/emulators/libretro/default.nix
index 9aea44a64ecf..f662279bd4b3 100644
--- a/pkgs/applications/emulators/libretro/default.nix
+++ b/pkgs/applications/emulators/libretro/default.nix
@@ -159,6 +159,8 @@ lib.makeScope newScope (self: {
 
   same_cdi = self.callPackage ./cores/same_cdi.nix { }; # the name is not a typo
 
+  sameduck = self.callPackage ./cores/sameduck.nix { };
+
   sameboy = self.callPackage ./cores/sameboy.nix { };
 
   scummvm = self.callPackage ./cores/scummvm.nix { };
