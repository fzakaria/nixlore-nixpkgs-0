From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gershwin-system: remove from nixpkgs
Date: Mon, 12 Oct 2026 20:59:29 +0000
Message-ID: <573368.patch.601fd392c7f8@nixpkgs.nixlore.dev>
In-Reply-To: <573368@nixpkgs.nixlore.dev>
References: <573368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573368/commits/601fd392c7f8707c6d9850a036e39980ac376ee4
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gershwin-system/package.nix | 34 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/ge/gershwin-system/package.nix

diff --git a/pkgs/by-name/ge/gershwin-system/package.nix b/pkgs/by-name/ge/gershwin-system/package.nix
deleted file mode 100644
index c967e9ca0e34..000000000000
--- a/pkgs/by-name/ge/gershwin-system/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "gershwin-system";
-  version = "0-unstable-2026-08-19";
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "gershwin-desktop";
-    repo = "gershwin-system";
-    rev = "a29ac743fea4388d580467e1998d7bf4c06b1de2";
-    hash = "sha256-T/1iGevtrkIfoUVDu645UTujd+lhUxOuGiYfCYlaCYw=";
-  };
-
-  dontBuild = true;
-
-  env.DESTDIR = placeholder "out";
-
-  meta = {
-    homepage = "https://github.com/gershwin-desktop/gershwin-system";
-    description = "Gershwin Desktop configuration defaults and scaffolding files";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [
-      OulipianSummer
-    ];
-  };
-  platforms = lib.platforms.linux;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index da334bcb1dda..dc8e0e5d1264 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -979,6 +979,7 @@ mapAliases {
   geos_3_9 = throw "geos_3_9 has been removed from nixpkgs. Please use a more recent 'geos' instead."; # Added 2025-09-21
   gepetto-viewer = throw "'gepetto-viewer' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
   gepetto-viewer-corba = throw "'gepetto-viewer-corba' has been removed, as authors and most users moved to viser"; # Added 2026-03-24
+  gershwin-system = throw "'gershwin-system' has been removed. There are no further plans to port Gershwin desktop into nixpkgs until the Gershwin ecosystem matures."; # Added 2026-10-14
   gexiv2 = throw "'gexiv2' attribute has been removed from nixpkgs. Use a 'gexiv2_*' attribute with an explicit ABI version instead."; # Added 2026-09-04
   gfie = throw "'gfie' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   gfn-electron = throw "gfn-electron has been removed from Nixpkgs as it's abandoned upstream"; # Added 2025-11-05
