From: "parth" <parth@mehrotra.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lockbook-desktop: fix missing runtime wayland
Date: Sat, 31 Oct 2026 18:50:46 +0000
Message-ID: <581492.patch.644069e8754a@nixpkgs.nixlore.dev>
In-Reply-To: <581492@nixpkgs.nixlore.dev>
References: <581492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581492/commits/644069e8754a42b004b4fb8088032c9d8b99e917
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 91afb4a61fa38f9fd1069dcd43cf286049c18518)
---
 pkgs/by-name/lo/lockbook-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lo/lockbook-desktop/package.nix b/pkgs/by-name/lo/lockbook-desktop/package.nix
index 236f73d4f66c..9fcf56ca052b 100644
--- a/pkgs/by-name/lo/lockbook-desktop/package.nix
+++ b/pkgs/by-name/lo/lockbook-desktop/package.nix
@@ -9,6 +9,7 @@
   gdk-pixbuf,
   libxkbcommon,
   vulkan-loader,
+  wayland,
   makeDesktopItem,
   autoPatchelfHook,
   copyDesktopItems,
@@ -45,6 +46,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   runtimeDependencies = [
     vulkan-loader
     libxkbcommon
+    wayland
   ];
 
   doCheck = false; # there are no cli tests
