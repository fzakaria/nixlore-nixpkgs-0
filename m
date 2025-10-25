From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firefox: remove gtk_modules derivation attribute
Date: Sat, 25 Oct 2025 01:42:20 +0000
Message-ID: <455419.patch.1173f0086308@nixpkgs.nixlore.dev>
In-Reply-To: <455419@nixpkgs.nixlore.dev>
References: <455419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455419/commits/1173f00863085020a90884eb1398d4048e56d3ae
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we intended to expose this value as derivation level
attribute (open to `overrideAttrs`).
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index c144a5076e75..76c51587ee04 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -316,7 +316,7 @@ let
         "--suffix"
         "GTK_PATH"
         ":"
-        "${lib.concatStringsSep ":" finalAttrs.gtk_modules}"
+        "${lib.concatStringsSep ":" (map (x: x + x.gtkModule) gtk_modules)}"
 
         "--suffix"
         "XDG_DATA_DIRS"
@@ -554,7 +554,6 @@ let
       preferLocalBuild = true;
 
       libs = lib.makeLibraryPath libs + ":" + lib.makeSearchPathOutput "lib" "lib64" libs;
-      gtk_modules = map (x: x + x.gtkModule) gtk_modules;
 
       passthru = {
         unwrapped = browser;
