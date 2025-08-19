From: "Kopatz" <7265381+Kropatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryubing: fix filepicker crash
Date: Tue, 19 Aug 2025 16:54:45 +0000
Message-ID: <435043.patch.e25f924179b7@nixpkgs.nixlore.dev>
In-Reply-To: <435043@nixpkgs.nixlore.dev>
References: <435043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435043/commits/e25f924179b7d64020fc49ef319eee6d3559484b
X-GitHub-Login: Kropatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryubing/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 4399fb5c3d55..ea690c0f8968 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -26,6 +26,8 @@
   udev,
   SDL2,
   SDL2_mixer,
+  gtk3,
+  wrapGAppsHook3,
 }:
 
 buildDotnetModule rec {
@@ -40,10 +42,14 @@ buildDotnetModule rec {
     hash = "sha256-6BCDFd0nU96OgI5lqf4fbyNkG4PS5P4raHVbvBAhB5A=";
   };
 
-  nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin [
-    cctools
-    darwin.sigtool
-  ];
+  nativeBuildInputs =
+    lib.optional stdenv.hostPlatform.isLinux [
+      wrapGAppsHook3
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin [
+      cctools
+      darwin.sigtool
+    ];
 
   enableParallelBuilding = false;
 
@@ -70,6 +76,7 @@ buildDotnetModule rec {
     libXext
     libXi
     libXrandr
+    gtk3
 
     # Headless executable
     libGL
