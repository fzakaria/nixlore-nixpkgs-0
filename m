From: "Vera Gonzalez" <me@vera.lgbt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nightfox-gtk-theme: update tweak variant list
Date: Tue, 04 Nov 2025 11:22:21 +0000
Message-ID: <458430.patch.bb38f0902d0f@nixpkgs.nixlore.dev>
In-Reply-To: <458430@nixpkgs.nixlore.dev>
References: <458430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458430/commits/bb38f0902d0fa7fb4f695e8bd6e44802682d444b
X-GitHub-Login: recursivepaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update `nativeBuildInputs` to include the `gnome-shell`

nixfmt

remove `gnome-shell` from `nativeBuildInputs`
---
 .../by-name/ni/nightfox-gtk-theme/package.nix | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ni/nightfox-gtk-theme/package.nix b/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
index 19cb96f8b529..930b58804aff 100644
--- a/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
+++ b/pkgs/by-name/ni/nightfox-gtk-theme/package.nix
@@ -35,14 +35,19 @@ let
     "yellow"
     "all"
   ];
-  tweakVariantList = [
-    "nord"
-    "carbon"
-    "black"
-    "float"
-    "outline"
-    "macos"
-  ];
+  tweakVariantList =
+    map (scheme: scheme + "fox") [
+      "carbon"
+      "dusk"
+      "nord"
+      "tera"
+    ]
+    ++ [
+      "black"
+      "float"
+      "outline"
+      "macos"
+    ];
   iconVariantList = [
     "Duskfox"
     "Duskfox-Alt"
