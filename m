From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] catnip-gtk4: drop
Date: Thu, 01 Jan 2026 22:17:08 +0000
Message-ID: <476061.patch.f68b81ded648@nixpkgs.nixlore.dev>
In-Reply-To: <476061@nixpkgs.nixlore.dev>
References: <476061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476061/commits/f68b81ded6485e19b2b3caae938d0790ac547fcd
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catnip-gtk4/package.nix | 50 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/ca/catnip-gtk4/package.nix

diff --git a/pkgs/by-name/ca/catnip-gtk4/package.nix b/pkgs/by-name/ca/catnip-gtk4/package.nix
deleted file mode 100644
index a5525d4b9ba0..000000000000
--- a/pkgs/by-name/ca/catnip-gtk4/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  pkg-config,
-  wrapGAppsHook4,
-  gobject-introspection,
-  gtk4,
-  libadwaita,
-}:
-
-buildGoModule {
-  pname = "catnip-gtk4";
-  version = "0-unstable-2023-06-17";
-
-  src = fetchFromGitHub {
-    owner = "diamondburned";
-    repo = "catnip-gtk4";
-    rev = "e635904af952fcee7e9f4b1a3e45ce8519428d9f";
-    hash = "sha256-yJNw/pDgvIzcX4H6RoFJBiRwzWQXWF3obUPxYf4ALOY=";
-  };
-
-  vendorHash = "sha256-gcr3e5Fm2xCTOoTgl71Dv3rxI6gQbqRz0M1NO7fAZk0=";
-
-  nativeBuildInputs = [
-    gobject-introspection
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gtk4
-    libadwaita
-  ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    description = "GTK4 frontend for catnip";
-    homepage = "https://github.com/diamondburned/catnip-gtk4";
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "catnip-gtk4";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d030feb70a0c..75fa571c7704 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -400,6 +400,7 @@ mapAliases {
   cataract = throw "'cataract' has been removed due to a lack of maintenace"; # Added 2025-08-25
   cataract-unstable = throw "'cataract-unstable' has been removed due to a lack of maintenace"; # Added 2025-08-25
   catch = throw "catch has been removed. Please upgrade to catch2 or catch2_3"; # Added 2025-08-21
+  catnip-gtk4 = throw "'catnip-gtk4' has been removed, as it has been unmaintained upstream since June 2023, use cavasik or cavalier instead"; # Added 2026-01-01
   cereal_1_3_0 = throw "cereal_1_3_0 has been removed as it was unused; use cereal intsead"; # Added 2025-09-12
   cereal_1_3_2 = throw "cereal_1_3_2 is now the only version and has been renamed to cereal"; # Added 2025-09-12
   certmgr-selfsigned = throw "'certmgr-selfsigned' has been renamed to/replaced by 'certmgr'"; # Converted to throw 2025-10-27
