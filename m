From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.m2000: init at 0-unstable-2026-03-31
Date: Tue, 30 Jun 2026 23:25:59 +0000
Message-ID: <537223.patch.7f295feb94d6@nixpkgs.nixlore.dev>
In-Reply-To: <537223@nixpkgs.nixlore.dev>
References: <537223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537223/commits/7f295feb94d6f300b547f49a3967d8f37a90e204
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/m2000.nix       | 26 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/m2000.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/m2000.nix b/pkgs/by-name/li/libretroPackages/cores/m2000.nix
new file mode 100644
index 000000000000..f479d23949fc
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/m2000.nix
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
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 9aea44a64ecf..3e86a3e41a63 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -104,6 +104,8 @@ lib.makeScope newScope (self: {
 
   mame2016 = self.callPackage ./cores/mame2016.nix { };
 
+  m2000 = self.callPackage ./cores/m2000.nix { };
+
   melonds = self.callPackage ./cores/melonds.nix { };
 
   melondsds = self.callPackage ./cores/melondsds.nix { };
