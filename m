From: "Marius DAVID" <git@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] skytemple: remove indirectly vulnerable webkitgtk_4_0
Date: Mon, 06 Oct 2025 16:31:55 +0000
Message-ID: <449192.patch.5eff282ce211@nixpkgs.nixlore.dev>
In-Reply-To: <449192@nixpkgs.nixlore.dev>
References: <449192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449192/commits/5eff282ce2117129c15c250ee30be0df292290b7
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skytemple/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sk/skytemple/package.nix b/pkgs/by-name/sk/skytemple/package.nix
index a38c59fd5ccf..9f8bdfb98c2d 100644
--- a/pkgs/by-name/sk/skytemple/package.nix
+++ b/pkgs/by-name/sk/skytemple/package.nix
@@ -4,7 +4,6 @@
   gobject-introspection,
   gtk3,
   gtksourceview4,
-  webkitgtk_4_0,
   wrapGAppsHook3,
   python3Packages,
 }:
@@ -26,10 +25,11 @@ python3Packages.buildPythonApplication rec {
   buildInputs = [
     gtk3
     gtksourceview4
-    # webkitgtk is used for rendering interactive statistics graph which
-    # can be seen by opening a ROM, entering Pokemon section, selecting
-    # any Pokemon, and clicking Stats and Moves tab.
-    webkitgtk_4_0
+    # SkyTemple uses webkitgtk 4.0 which is depend on libsoup2, an
+    # unmaintained library. Since it is optional, do not use it.
+    # It is only used to add interactive monster XP curver, that
+    # can alternatively be opened in the web browser (and is also
+    # rendered in-app as non-interactive image)
   ];
 
   nativeBuildInputs = [
