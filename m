From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyprland-protocols: 0.7.0 -> 0.8.0
Date: Wed, 28 Oct 2026 11:12:55 +0000
Message-ID: <580005.patch.9be6f1804426@nixpkgs.nixlore.dev>
In-Reply-To: <580005@nixpkgs.nixlore.dev>
References: <580005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580005/commits/9be6f1804426651f78264b4b245a258f194ab9f0
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-protocols/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-protocols/package.nix b/pkgs/by-name/hy/hyprland-protocols/package.nix
index 32080ececc2f..0a0a16a6453c 100644
--- a/pkgs/by-name/hy/hyprland-protocols/package.nix
+++ b/pkgs/by-name/hy/hyprland-protocols/package.nix
@@ -2,27 +2,27 @@
   lib,
   gcc16Stdenv,
   fetchFromGitHub,
-  meson,
-  ninja,
+  cmake,
+  nix-update-script,
 }:
 gcc16Stdenv.mkDerivation (finalAttrs: {
   pname = "hyprland-protocols";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = "hyprland-protocols";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-+KEVnKBe8wz+a6dTLq8YDcF3UrhQElwsYJaVaHXJtoI=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g09dB6NCTzD4F6YgYrGXRhUfG52xwxUtlMAbHvv/1gE=";
   };
 
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
+  nativeBuildInputs = [ cmake ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/hyprwm/hyprland-protocols";
+    changelog = "https://github.com/hyprwm/hyprland-protocols/releases/tag/${finalAttrs.src.tag}";
     description = "Wayland protocol extensions for Hyprland";
     license = lib.licenses.bsd3;
     teams = [ lib.teams.hyprland ];
