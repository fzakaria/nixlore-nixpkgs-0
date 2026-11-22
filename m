From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] conky: move function args into default.nix
Date: Sun, 22 Nov 2026 20:59:30 +0000
Message-ID: <591846.patch.80f656f0abd6@nixpkgs.nixlore.dev>
In-Reply-To: <591846@nixpkgs.nixlore.dev>
References: <591846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591846/commits/80f656f0abd65be6169953c3de0f91bd5ad78386
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/conky/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix          | 8 +-------
 2 files changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index cefba11fd847..6a835504d3ee 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -46,7 +46,7 @@
   imlib2 ? null,
 
   luaSupport ? true,
-  lua ? null,
+  lua5_5 ? null,
   luaImlib2Support ? luaSupport && imlib2Support,
   luaCairoSupport ? luaSupport && (x11Support || waylandSupport),
   cairo ? null,
@@ -71,7 +71,9 @@
   versionCheckHook,
   expat,
 }:
-
+let
+  lua = lua5_5;
+in
 assert docsSupport -> pandoc != null && python3 != null;
 
 assert ncursesSupport -> ncurses != null;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 84975494cd37..35fce2984b63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7077,13 +7077,7 @@ with pkgs;
     enableExperimental = true;
   };
 
-  conky = callPackage ../os-specific/linux/conky (
-    {
-      lua = lua5_5;
-      inherit (linuxPackages.nvidia_x11.settings) libXNVCtrl;
-    }
-    // config.conky or { }
-  );
+  conky = callPackage ../os-specific/linux/conky { };
 
   # Darwin package set
   #
