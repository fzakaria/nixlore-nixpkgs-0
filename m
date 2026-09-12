From: "kylerisse" <kylerisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrct2: update darwin patch to match upstream styling change
Date: Sat, 12 Sep 2026 05:34:45 +0000
Message-ID: <562475.patch.f6e0ad363648@nixpkgs.nixlore.dev>
In-Reply-To: <562475@nixpkgs.nixlore.dev>
References: <562475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562475/commits/f6e0ad363648684d2fa1c5ea2d0e2de9a8298dae
X-GitHub-Login: kylerisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 6ceec0a99ae6..a814b0a15a32 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -171,8 +171,8 @@ stdenv.mkDerivation (finalAttrs: {
     # sdl2-compat is the default for SDL2 in Nixpkgs, which has issues on Darwin.
     # Set OpenGL as the default renderer in Darwin to bypass them.
     substituteInPlace src/openrct2/config/Config.cpp \
-        --replace-fail 'DrawingEngine::SoftwareWithHardwareDisplay, Enum_DrawingEngine)' \
-                       'DrawingEngine::OpenGL, Enum_DrawingEngine)'
+        --replace-fail 'DrawingEngine::softwareWithHardwareDisplay, Enum_DrawingEngine)' \
+                       'DrawingEngine::openGL, Enum_DrawingEngine)'
 
     # Wrapping with --rct*-data-path will not work on Darwin for OpenRCT2.app.
     # This simply sets that data path as the default in source, if defined.
