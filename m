From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.okular: fix custom stamp extreme downsampling
Date: Tue, 23 Dec 2025 16:07:11 +0000
Message-ID: <473611.patch.57af4f9cd328@nixpkgs.nixlore.dev>
In-Reply-To: <473611@nixpkgs.nixlore.dev>
References: <473611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473611/commits/57af4f9cd3289c6bbd29cff5ff07b7be9aa2c143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c3829b59b5685b9d355d0a6160a998cb0ff7346f)
---
 pkgs/kde/gear/okular/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/kde/gear/okular/default.nix b/pkgs/kde/gear/okular/default.nix
index d55b5cd4bb0b..141d1dc24702 100644
--- a/pkgs/kde/gear/okular/default.nix
+++ b/pkgs/kde/gear/okular/default.nix
@@ -10,6 +10,7 @@
   libzip,
   djvulibre,
   ebook_tools,
+  fetchpatch,
   discount,
 }:
 mkKdeDerivation {
@@ -30,5 +31,12 @@ mkKdeDerivation {
     ebook_tools
     discount
   ];
+  patches = [
+    (fetchpatch {
+      name = "okular-extreme-downsample-fix.patch";
+      url = "https://invent.kde.org/graphics/okular/-/commit/554b4c12aecd5c84c9d47b29de091af1afe8e346.patch";
+      hash = "sha256-S338z+92nBYMP6uqvk7rP9AsIoZ0JJCVu9Wo4NVSufk=";
+    })
+  ];
   meta.mainProgram = "okular";
 }
