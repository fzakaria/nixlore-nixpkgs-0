From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] image-roll: drop
Date: Sun, 15 Feb 2026 21:22:44 +0000
Message-ID: <490832.patch.ec9b07951839@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832/commits/ec9b079518390c978984901aad8164e851291cc0
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/image-roll/package.nix | 53 --------------------------
 pkgs/top-level/aliases.nix             |  1 +
 2 files changed, 1 insertion(+), 53 deletions(-)
 delete mode 100644 pkgs/by-name/im/image-roll/package.nix

diff --git a/pkgs/by-name/im/image-roll/package.nix b/pkgs/by-name/im/image-roll/package.nix
deleted file mode 100644
index f04c8cd4b4e0..000000000000
--- a/pkgs/by-name/im/image-roll/package.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  glib,
-  pkg-config,
-  wrapGAppsHook4,
-  gtk4,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "image-roll";
-  version = "2.1.0";
-
-  src = fetchFromGitHub {
-    owner = "weclaw1";
-    repo = "image-roll";
-    rev = finalAttrs.version;
-    sha256 = "sha256-CC40TU38bJFnbJl2EHqeB9RBvbVUrBmRdZVS2GxqGu4=";
-  };
-
-  cargoHash = "sha256-oKJknLKkoutPU85gbgi+369fczLghDuvT+t7R0nHwOI=";
-
-  nativeBuildInputs = [
-    glib
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [ gtk4 ];
-
-  checkFlags = [
-    # fails in the sandbox
-    "--skip=file_list::tests"
-
-    # sometimes fails on darwin
-    "--skip=image_list::tests::save_current_image_overwrites_image_at_current_image_path_when_filename_is_set_to_none"
-  ];
-
-  postInstall = ''
-    install -Dm444 src/resources/com.github.weclaw1.ImageRoll.desktop -t $out/share/applications/
-    install -Dm444 src/resources/com.github.weclaw1.ImageRoll.svg -t $out/share/icons/hicolor/scalable/apps/
-    install -Dm444 src/resources/com.github.weclaw1.ImageRoll.metainfo.xml -t $out/share/metainfo/
-  '';
-
-  meta = {
-    description = "Simple and fast GTK image viewer with basic image manipulation tools";
-    mainProgram = "image-roll";
-    homepage = "https://github.com/weclaw1/image-roll";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e089aa5940da..5c727407c4db 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -994,6 +994,7 @@ mapAliases {
   icu69 = throw "ICU 69 has been removed as it is obsolete and no longer used by anything in Nixpkgs"; # Added 2026-04-20
   igvm-tooling = throw "'igvm-tooling' has been removed as it is poorly maintained upstream and a dependency has been marked insecure."; # Added 2025-09-03
   ikos = throw "ikos has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-10
+  image-roll = throw "'image-roll' has been removed as it has been unmaintained upstream since July 2022"; # Added 2026-02-15
   imagemagick6 = throw "'imagemagick6' was removed because it is outdated. Use 'imagemagick' instead."; # added 2026-02-27
   imagemagick6_light = throw "'imagemagick6_light' was removed because it is outdated. Use 'imagemagick_light' instead."; # added 2026-02-27
   imagemagick6Big = throw "'imagemagick6Big' was removed because it is outdated. Use 'imagemagickBig' instead."; # added 2026-02-27
