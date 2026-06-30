From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.freechaf: init at 0-unstable-2026-04-20
Date: Tue, 30 Jun 2026 23:10:44 +0000
Message-ID: <537217.patch.8aec63ba82fe@nixpkgs.nixlore.dev>
In-Reply-To: <537217@nixpkgs.nixlore.dev>
References: <537217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537217/commits/8aec63ba82fe4a9c7660bba90e99a02639f7dedb
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/freechaf.nix    | 26 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/freechaf.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/freechaf.nix b/pkgs/by-name/li/libretroPackages/cores/freechaf.nix
new file mode 100644
index 000000000000..25e6bbf3325d
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/freechaf.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "freechaf";
+  version = "0-unstable-2026-04-20";
+
+  src = fetchFromGitHub {
+    owner = "libretro";
+    repo = "FreeChaF";
+    rev = "76c7a84f1f7e80f3e6f2bba96fe100cb24e99124";
+    hash = "sha256-gLmDO2yzZbdcD82IUT6NWR0umUExtBqnAK+ltBxGPiM=";
+    fetchSubmodules = true;
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Fairchild Channel F emulator core for libretro";
+    homepage = "https://github.com/libretro/FreeChaF";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index cb762108f18c..c2d23e4ef01e 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -74,6 +74,8 @@ lib.makeScope newScope (self: {
 
   fmsx = self.callPackage ./cores/fmsx.nix { };
 
+  freechaf = self.callPackage ./cores/freechaf.nix { };
+
   freeintv = self.callPackage ./cores/freeintv.nix { };
 
   fuse = self.callPackage ./cores/fuse.nix { };
