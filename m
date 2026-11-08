From: "Ben C" <ben@bwc9876.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] owmods-gui: use system aws-lc
Date: Sun, 08 Nov 2026 19:24:26 +0000
Message-ID: <585063.patch.45f6bbd4d8ed@nixpkgs.nixlore.dev>
In-Reply-To: <585063@nixpkgs.nixlore.dev>
References: <585063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585063/commits/45f6bbd4d8edf6d513d55276dea3b80820f2a92a
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owmods-gui/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
index a842fc344ce6..2461d053fc68 100644
--- a/pkgs/by-name/ow/owmods-gui/package.nix
+++ b/pkgs/by-name/ow/owmods-gui/package.nix
@@ -16,6 +16,7 @@
   makeBinaryWrapper,
   mono,
   jq,
+  aws-lc,
   wrapWithMono ? true,
   nix-update-script,
 }:
@@ -75,14 +76,17 @@ rustPlatform.buildRustPackage {
     makeBinaryWrapper
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    aws-lc
+  ]
+  ++ (lib.optionals stdenv.hostPlatform.isLinux [
     dbus
     libsoup_3
     glib
     librsvg
     glib-networking
     webkitgtk_4_1
-  ];
+  ]);
 
   buildAndTestSubdir = "owmods_gui/backend";
 
