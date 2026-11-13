From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photocraft: 0.22.0 -> 0.23.1
Date: Fri, 13 Nov 2026 16:06:00 +0000
Message-ID: <587742.patch.851b4598f233@nixpkgs.nixlore.dev>
In-Reply-To: <587742@nixpkgs.nixlore.dev>
References: <587742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587742/commits/851b4598f233a0b8c3b0724de36a2b0c90285058
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index aa83e6c513ed..f249e6238194 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   versionCheckHook,
   craft-fonts,
+  craft-i18n,
   dbus,
   libx11,
   libxcb,
@@ -33,7 +34,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "photocraft";
-  version = "0.22.0";
+  version = "0.23.1";
 
   __structuredAttrs = true;
 
@@ -41,10 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "photocraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MiFfQFRWdlW1F3rdTtNaDkcLXJbRj7teGac5+/AAiSs=";
+    hash = "sha256-EhyYkRRQBvVX6CbSJX8gk4UOi/zHlE/jgC8wYUfm0ew=";
   };
 
-  cargoHash = "sha256-6fNECf/SmFNCK0qO7o61tsCsAo89ZVidZv0w1FcbPZI=";
+  cargoHash = "sha256-1L3JH41lUlbGF+Jq+XKb9t32EfvTdSpgd0GkkVPMg5E=";
 
   cargoBuildFlags = [
     "--package=photocraft"
@@ -54,6 +55,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     CRAFT_FONTS_DIR = craft-fonts;
     CRAFT_FONTS_REQUIRED = "1";
+    CRAFT_I18N_DIR = craft-i18n;
+    CRAFT_I18N_REQUIRED = "1";
   };
 
   # The `photocraft` crate runs live GPU tests; software rendering in CI is too slow.
