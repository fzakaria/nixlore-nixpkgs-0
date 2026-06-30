From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libretro.jollycv: init at 0-unstable-2026-04-02
Date: Tue, 30 Jun 2026 23:20:54 +0000
Message-ID: <537221.patch.46a51d63dd13@nixpkgs.nixlore.dev>
In-Reply-To: <537221@nixpkgs.nixlore.dev>
References: <537221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537221/commits/46a51d63dd13b7b26f10790c86fa4265e18dfd0b
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/jollycv.nix     | 37 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/jollycv.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/jollycv.nix b/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
new file mode 100644
index 000000000000..02fe4f7dee60
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/jollycv.nix
@@ -0,0 +1,37 @@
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
+    # The libretro Makefile writes object files outside sourceRoot.
+    chmod -R u+w ../deps ../src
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
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 0a8296d5d411..bb6005d8c751 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -96,6 +96,8 @@ lib.makeScope newScope (self: {
 
   jaxe = self.callPackage ./cores/jaxe.nix { };
 
+  jollycv = self.callPackage ./cores/jollycv.nix { };
+
   mame = self.callPackage ./cores/mame.nix { };
 
   mame2000 = self.callPackage ./cores/mame2000.nix { };
