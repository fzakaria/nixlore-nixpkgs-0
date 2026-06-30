From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.x1: init at 0-unstable-2026-04-20
Date: Tue, 30 Jun 2026 23:46:16 +0000
Message-ID: <537229.patch.ebb994f322eb@nixpkgs.nixlore.dev>
In-Reply-To: <537229@nixpkgs.nixlore.dev>
References: <537229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537229/commits/ebb994f322ebff702865b46514f1e945e5185ba3
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/li/libretroPackages/cores/x1.nix | 33 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/x1.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/x1.nix b/pkgs/by-name/li/libretroPackages/cores/x1.nix
new file mode 100644
index 000000000000..fc2b0d82c955
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/x1.nix
@@ -0,0 +1,33 @@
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
+  sourceRoot = "source";
+  makefile = "libretro/Makefile.libretro";
+
+  postPatch = ''
+    substituteInPlace libretro/Makefile.libretro \
+      --replace-fail 'XMIL_PATH := ..' 'XMIL_PATH := .' \
+      --replace-fail 'CORE_DIR := .' 'CORE_DIR := libretro' \
+      --replace-fail '--version-script=link.T' '--version-script=libretro/link.T'
+  '';
+
+  meta = {
+    description = "Sharp X1 emulator core for libretro";
+    homepage = "https://github.com/libretro/xmil-libretro";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 0a8296d5d411..c33072360c47 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -231,5 +231,7 @@ lib.makeScope newScope (self: {
 
   virtualjaguar = self.callPackage ./cores/virtualjaguar.nix { };
 
+  x1 = self.callPackage ./cores/x1.nix { };
+
   yabause = self.callPackage ./cores/yabause.nix { };
 })
