From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gearcoleco: init at 1.6.6
Date: Tue, 30 Jun 2026 22:55:31 +0000
Message-ID: <537211.patch.1a3dce4b9e20@nixpkgs.nixlore.dev>
In-Reply-To: <537211@nixpkgs.nixlore.dev>
References: <537211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537211/commits/1a3dce4b9e200e83a3c014b60e04e4d8277d1b63
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/gearcoleco.nix  | 35 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
new file mode 100644
index 000000000000..9b96f85a77c7
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/gearcoleco.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+}:
+
+mkLibretroCore {
+  core = "gearcoleco";
+  version = "1.6.6";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "Gearcoleco";
+    tag = "1.6.6";
+    hash = "sha256-4zxHejYWlmVpeLxlTpbYSA34ICUBjiEXrH0WyWygdj8=";
+  };
+
+  sourceRoot = "source/platforms/libretro";
+  makefile = "Makefile";
+
+  extraNativeBuildInputs = [ gitMinimal ];
+
+  postPatch = ''
+    # The libretro Makefile writes object files outside sourceRoot.
+    chmod -R u+w ../../src ../shared/dependencies/miniz
+  '';
+
+  meta = {
+    description = "ColecoVision emulator core for libretro";
+    homepage = "https://github.com/drhelius/Gearcoleco";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index cb762108f18c..f6ed79d7b5e9 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -82,6 +82,8 @@ lib.makeScope newScope (self: {
 
   genesis-plus-gx = self.callPackage ./cores/genesis-plus-gx.nix { };
 
+  gearcoleco = self.callPackage ./cores/gearcoleco.nix { };
+
   gpsp = self.callPackage ./cores/gpsp.nix { };
 
   gw = self.callPackage ./cores/gw.nix { };
