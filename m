From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.jaxe: init at 0-unstable-2026-04-02
Date: Tue, 30 Jun 2026 23:15:49 +0000
Message-ID: <537219.patch.ea262317f682@nixpkgs.nixlore.dev>
In-Reply-To: <537219@nixpkgs.nixlore.dev>
References: <537219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537219/commits/ea262317f682153e12c15318b5e404ff253b85e2
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/jaxe.nix        | 24 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/jaxe.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/jaxe.nix b/pkgs/by-name/li/libretroPackages/cores/jaxe.nix
new file mode 100644
index 000000000000..996e6a6d222d
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/jaxe.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "jaxe";
+  version = "0-unstable-2026-04-02";
+
+  src = fetchFromGitHub {
+    owner = "kurtjd";
+    repo = "jaxe";
+    rev = "581befc5d7273abc20ea1b137744f414aa70592c";
+    hash = "sha256-jJPg4qRxraz9wycAiWNgwXXZMF2qG8hQv7Bfexkwyqs=";
+    fetchSubmodules = true;
+  };
+
+  meta = {
+    description = "CHIP-8, S-CHIP, and XO-CHIP emulator core for libretro";
+    homepage = "https://github.com/kurtjd/jaxe";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index cb762108f18c..49effdc91231 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -90,6 +90,8 @@ lib.makeScope newScope (self: {
 
   hatari = self.callPackage ./cores/hatari.nix { };
 
+  jaxe = self.callPackage ./cores/jaxe.nix { };
+
   mame = self.callPackage ./cores/mame.nix { };
 
   mame2000 = self.callPackage ./cores/mame2000.nix { };
