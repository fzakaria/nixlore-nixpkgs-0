From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tail-tray: 0.2.23 -> 0.2.27
Date: Wed, 12 Nov 2025 07:42:56 +0000
Message-ID: <460869.patch.b884088c118b@nixpkgs.nixlore.dev>
In-Reply-To: <460869@nixpkgs.nixlore.dev>
References: <460869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460869/commits/b884088c118b31c50b56bdc2af74b65fc7a8582b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfbc41e7cbe43a97f942863a2db17cc3161daf45)
---
 pkgs/by-name/ta/tail-tray/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 883285623381..cdb9cf9b9a8b 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   davfs2,
   cmake,
   extra-cmake-modules,
@@ -12,24 +11,15 @@
 
 stdenv.mkDerivation rec {
   pname = "tail-tray";
-  version = "0.2.23";
+  version = "0.2.27";
 
   src = fetchFromGitHub {
     owner = "SneWs";
     repo = "tail-tray";
     tag = "v${version}";
-    hash = "sha256-fnr7EheVG3G4oLAe9liAy5qCDED/7eL0mUiE0qXsco4=";
+    hash = "sha256-/T7t8I1cfhNmTW277X8lz68qsp2KIDJPxAgUibh6O+w=";
   };
 
-  patches = [
-    # https://github.com/SneWs/tail-tray/pull/82
-    (fetchpatch {
-      name = "dont-use-absoulte-paths-in-desktop-file.patch";
-      url = "https://github.com/SneWs/tail-tray/commit/08aa4a4e061f21c2dcd07c94249f2eb15c4e4416.patch";
-      hash = "sha256-6YOJes40e2rgVabYns55M5h1FGyFG+gjSewCaXesT8U=";
-    })
-  ];
-
   nativeBuildInputs = with kdePackages; [
     wrapQtAppsHook
     qttools
