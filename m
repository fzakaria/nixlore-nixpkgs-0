From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] xdg-desktop-portal-cosmic: use system zstd
Date: Tue, 03 Nov 2026 01:08:15 +0000
Message-ID: <582500.patch.572c7c3c9ac9@nixpkgs.nixlore.dev>
In-Reply-To: <582500@nixpkgs.nixlore.dev>
References: <582500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582500/commits/572c7c3c9ac972f369ff4220873656caa4ab89a9
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we now force rust packages/anything using the cargo setup hook to use
our system versions of some common libraries, including zstd. this fixes
the build on current staging-next.

https://hydra.nixos.org/build/351826537
---
 pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
index ca5b86a71421..19fd271fefeb 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-cosmic/package.nix
@@ -10,6 +10,7 @@
   util-linux,
   libgbm,
   pipewire,
+  zstd,
   gst_all_1,
   cosmic-wallpapers,
   nix-update-script,
@@ -47,6 +48,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib
     libgbm
     pipewire
+    zstd
   ];
 
   checkInputs = [ gst_all_1.gstreamer ];
