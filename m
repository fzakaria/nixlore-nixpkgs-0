From: =?utf-8?q?Annt=C3=B3in_Wilkinson?= <anntoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keymapper: 5.3.1 -> 5.7.0
Date: Sat, 22 Aug 2026 13:00:05 +0000
Message-ID: <555392.patch.e00cfc2009f8@nixpkgs.nixlore.dev>
In-Reply-To: <555392@nixpkgs.nixlore.dev>
References: <555392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555392/commits/e00cfc2009f88b9a6e3e8d339c525d766c8ca761
X-GitHub-Login: Anntoin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/houmain/keymapper/blob/5.7.0/CHANGELOG.md

Notable changes across 5.3.2 → 5.7.0:
- 5.7.0: IPC socket fd leak fix (SOCK_CLOEXEC) preventing
  'Binding control port failed' errors (#388); Karabiner-Elements
  coexistence (#376); timeout after key release in input expressions
- 5.6.0: Timeouts in input expressions with ? prefix (#372);
  tray menu sync fix on Linux (#370)
- 5.5.1: xwayland detection robustness, tray icon fixes,
  keymapperd reconnection fix
- 5.5.0: Mouse support on macOS (#228); keymapperctl --type-stdin
  (#356); action limit raised to 1024
- 5.4.2: keymapperctl --wait timeout fix (#355)
- 5.4.1: Any expression fix, empty string comparison fixes
- 5.4.0: (see changelog)
- 5.3.2: Concurrent output fix, empty strings in context filters

Assisted-by: Hermes:glm-5.2 [gh] [nix-build]
---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/ke/keymapper/package.nix | 7 +++----
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7667360d7624..3d8066162237 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1948,6 +1948,12 @@
     githubId = 51257127;
     name = "anntnzrb";
   };
+  anntoin = {
+    email = "anntoin@gmail.com";
+    github = "Anntoin";
+    githubId = 3289027;
+    name = "Anntóin Wilkinson";
+  };
   anoa = {
     matrix = "@andrewm:amorgan.xyz";
     email = "andrew@amorgan.xyz";
diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
index 79d786145ee4..c036305e036d 100644
--- a/pkgs/by-name/ke/keymapper/package.nix
+++ b/pkgs/by-name/ke/keymapper/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keymapper";
-  version = "5.3.1";
+  version = "5.7.0";
 
   src = fetchFromGitHub {
     owner = "houmain";
     repo = "keymapper";
     tag = finalAttrs.version;
-    hash = "sha256-YKfKgsrjDrskLEoYCSRMYco7+7E/sgXFAMEwwm7rs7w=";
+    hash = "sha256-w6QZlpONbJRY0PxbL1FyDMqG/y5DA7SzDbwobvpGB7o=";
   };
 
   # all the following must be in nativeBuildInputs
@@ -47,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/houmain/keymapper";
     license = lib.licenses.gpl3Only;
     mainProgram = "keymapper";
-    maintainers = [
-    ];
+    maintainers = with lib.maintainers; [ anntoin ];
     platforms = lib.platforms.linux;
   };
 })
