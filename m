From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.gearsystem: init at 3.9.12
Date: Tue, 30 Jun 2026 23:00:35 +0000
Message-ID: <537212.patch.52250d40fae3@nixpkgs.nixlore.dev>
In-Reply-To: <537212@nixpkgs.nixlore.dev>
References: <537212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537212/commits/52250d40fae34efbeea432ae1a2a3ea1a62d99a2
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/gearsystem.nix  | 35 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/gearsystem.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
new file mode 100644
index 000000000000..2ab637d46251
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/gearsystem.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+}:
+
+mkLibretroCore {
+  core = "gearsystem";
+  version = "3.9.12";
+
+  src = fetchFromGitHub {
+    owner = "drhelius";
+    repo = "gearsystem";
+    tag = "3.9.12";
+    hash = "sha256-KMPhP8VHqDIGVTzmLo0a5HM84Wlef41whiXR3S9YQ0M=";
+  };
+
+  sourceRoot = "source/platforms/libretro";
+  makefile = "Makefile";
+
+  extraNativeBuildInputs = [ gitMinimal ];
+
+  postPatch = ''
+    # The libretro Makefile writes object files outside sourceRoot.
+    chmod -R u+w ../../src ../shared/dependencies
+  '';
+
+  meta = {
+    description = "Sega Master System, Game Gear, and SG-1000 emulator core for libretro";
+    homepage = "https://github.com/drhelius/gearsystem";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 0a8296d5d411..27bfb2f36dad 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -86,6 +86,8 @@ lib.makeScope newScope (self: {
 
   gearcoleco = self.callPackage ./cores/gearcoleco.nix { };
 
+  gearsystem = self.callPackage ./cores/gearsystem.nix { };
+
   gpsp = self.callPackage ./cores/gpsp.nix { };
 
   gw = self.callPackage ./cores/gw.nix { };
