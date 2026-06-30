From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.sameduck: init at 0-unstable-2026-04-20
Date: Tue, 30 Jun 2026 23:36:07 +0000
Message-ID: <537226.patch.3dcd84250833@nixpkgs.nixlore.dev>
In-Reply-To: <537226@nixpkgs.nixlore.dev>
References: <537226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537226/commits/3dcd8425083356085bd46723344808ac2157a33e
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/sameduck.nix    | 32 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/sameduck.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/sameduck.nix b/pkgs/by-name/li/libretroPackages/cores/sameduck.nix
new file mode 100644
index 000000000000..11d1a822afed
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/sameduck.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitMinimal,
+  mkLibretroCore,
+  which,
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
+  extraNativeBuildInputs = [
+    gitMinimal
+    which
+  ];
+  preBuild = "cd libretro";
+  makefile = "Makefile";
+
+  meta = {
+    description = "Mega Duck emulator core for libretro";
+    homepage = "https://github.com/libretro/sameduck";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 0a8296d5d411..37e1520994db 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -169,6 +169,8 @@ lib.makeScope newScope (self: {
 
   same_cdi = self.callPackage ./cores/same_cdi.nix { }; # the name is not a typo
 
+  sameduck = self.callPackage ./cores/sameduck.nix { };
+
   sameboy = self.callPackage ./cores/sameboy.nix { };
 
   scummvm = self.callPackage ./cores/scummvm.nix { };
