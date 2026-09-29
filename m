From: "fl42v" <139992621+fl42v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.8.4 -> 0.9.8
Date: Tue, 29 Sep 2026 23:24:00 +0000
Message-ID: <568428.patch.a2df7f100b00@nixpkgs.nixlore.dev>
In-Reply-To: <568428@nixpkgs.nixlore.dev>
References: <568428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568428/commits/a2df7f100b00619b2331a3e3ce9633edaa1aac6f
X-GitHub-Login: fl42v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update to latest tag (webkitgtk necessary for webxdc mini-apps)
- wrapGAppsHook4, "link" with gstreamer (fixes crashes on activating emoji picker and playing voice messages on non-gnome DEs)
---
 pkgs/by-name/pa/parla/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index a21d31f32ba5..cbbf2efeb413 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -12,11 +12,14 @@
   pkg-config,
   stdenv,
   vala,
+  gst_all_1,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.8.2";
+  version = "0.9.8";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -24,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-BdmIbqYG5Ht4gH300j/BVPx+TKCxce/DippezOVa0m0=";
+    hash = "sha256-7A77iywQfi+C1s6gZhrYPyHykUSOEd/bDGHjDT+vEvA=";
   };
 
   nativeBuildInputs = [
@@ -32,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     vala
+    wrapGAppsHook4
   ];
 
   mesonFlags = [
@@ -43,7 +47,14 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     json-glib
     libadwaita
-  ];
+    webkitgtk_6_0
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+  ]);
 
   passthru.updateScript = nix-update-script { };
 
