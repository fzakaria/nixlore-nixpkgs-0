From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPackages: use makeScope to make kodi packages extendable more easily
Date: Mon, 19 Oct 2026 08:45:08 +0000
Message-ID: <575885.patch.e4058eb925e6@nixpkgs.nixlore.dev>
In-Reply-To: <575885@nixpkgs.nixlore.dev>
References: <575885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575885/commits/e4058eb925e6decda7a3121d67b3823e99bcd396
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/kodi-packages.nix | 33 +++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index 3e966b4f6a37..596453316cec 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -11,6 +11,7 @@ let
     catAttrs
     concatLists
     filter
+    makeScope
     optionalAttrs
     unique
     ;
@@ -25,8 +26,6 @@ let
     twenty-fortyeight
     ;
 
-  callPackage = newScope self;
-
   # Check whether a derivation provides a Kodi addon.
   hasKodiAddon = drv: drv ? kodiAddonFor && drv.kodiAddonFor == kodi;
 
@@ -38,13 +37,18 @@ let
     in
     unique (modules ++ concatLists (catAttrs "requiredKodiAddons" modules));
 
-  self = {
+in
+makeScope newScope (
+  self:
+  let
+    inherit (self) callPackage;
+  in
+  {
     addonDir = "/share/kodi/addons";
 
     rel = kodi.kodiReleaseName;
 
     inherit
-      callPackage
       kodi
       hasKodiAddon
       requiredKodiAddons
@@ -260,16 +264,15 @@ let
     trakt-module = callPackage ../applications/video/kodi/addons/trakt-module { };
 
     trakt = callPackage ../applications/video/kodi/addons/trakt { };
-  };
-in
-self
-// optionalAttrs config.allowAliases {
-  # deprecated or renamed packages
+  }
+  // optionalAttrs config.allowAliases {
+    # deprecated or renamed packages
 
-  controllers =
-    throw
-      "kodi.packages.controllers has been replaced with kodi.packages.controller-topology-project - a package which contains a large number of controller profiles."
-      { };
+    controllers =
+      throw
+        "kodi.packages.controllers has been replaced with kodi.packages.controller-topology-project - a package which contains a large number of controller profiles."
+        { };
 
-  svtplay = throw "kodiPackages.svtplay has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-12
-}
+    svtplay = throw "kodiPackages.svtplay has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-12
+  }
+)
