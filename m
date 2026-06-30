From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.theodore: init at 0-unstable-2026-04-03
Date: Tue, 30 Jun 2026 23:41:12 +0000
Message-ID: <537228.patch.28dea62c35b8@nixpkgs.nixlore.dev>
In-Reply-To: <537228@nixpkgs.nixlore.dev>
References: <537228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537228/commits/28dea62c35b8b3ec6092ca4efafc422b0e01d040
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/theodore.nix    | 25 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/theodore.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/theodore.nix b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
new file mode 100644
index 000000000000..37a2636edf2d
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/theodore.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "theodore";
+  version = "0-unstable-2026-04-03";
+
+  src = fetchFromGitHub {
+    owner = "Zlika";
+    repo = "theodore";
+    rev = "121ae2513d3ee29f0aaf765a64dc086d57e7a4c7";
+    hash = "sha256-dEBjoxtX59J4pHMbLLlcJTh/R0458B9XkfvYHSGX89Q=";
+  };
+
+  makefile = "Makefile";
+
+  meta = {
+    description = "Thomson MO/TO emulator core for libretro";
+    homepage = "https://github.com/Zlika/theodore";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index cb762108f18c..d2fa0c816a76 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -185,6 +185,8 @@ lib.makeScope newScope (self: {
 
   tgbdual = self.callPackage ./cores/tgbdual.nix { };
 
+  theodore = self.callPackage ./cores/theodore.nix { };
+
   thepowdertoy = self.callPackage ./cores/thepowdertoy.nix { };
 
   tic80 = self.callPackage ./cores/tic80.nix { };
