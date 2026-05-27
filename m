From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyglossary-gui: switch to gtk4
Date: Wed, 27 May 2026 01:33:08 +0000
Message-ID: <524659.patch.29605d3f95e8@nixpkgs.nixlore.dev>
In-Reply-To: <524659@nixpkgs.nixlore.dev>
References: <524659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524659/commits/29605d3f95e886db5491e64b4ae0520661ff7256
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could have been done since upstream's [`4.6.0` release][1]

[1]: https://github.com/ilius/pyglossary/releases/tag/4.6.0
---
 pkgs/development/python-modules/pyglossary/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyglossary/default.nix b/pkgs/development/python-modules/pyglossary/default.nix
index 9543e9f2f1aa..9ffef926ce59 100644
--- a/pkgs/development/python-modules/pyglossary/default.nix
+++ b/pkgs/development/python-modules/pyglossary/default.nix
@@ -12,7 +12,7 @@
 
   # nativeBuildInputs for GUI
   gobject-introspection,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
 
   # dependencies (required for most functionality)
   pyicu,
@@ -20,7 +20,7 @@
   enableGui ? false,
   # for GUI only
   pygobject3,
-  gtk3,
+  gtk4,
   enableCmd ? false,
   prompt-toolkit,
   tqdm,
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optionals enableGui [
     gobject-introspection
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   dependencies = [
@@ -59,7 +59,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   buildInputs = lib.optionals enableGui [
-    gtk3
+    gtk4
   ];
 
   # Many issues with the tests: They require `cd tests` in `preCheck`; Some of
