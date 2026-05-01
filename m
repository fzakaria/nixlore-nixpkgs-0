From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] venator: fix blank UI on NVIDIA GPU and X11
Date: Fri, 01 May 2026 18:08:30 +0000
Message-ID: <515556.patch.5509868187c6@nixpkgs.nixlore.dev>
In-Reply-To: <515556@nixpkgs.nixlore.dev>
References: <515556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515556/commits/5509868187c6d66b331baaaba98facc89e894425
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tauri-apps/tauri/issues/9394
---
 pkgs/by-name/ve/venator/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ve/venator/package.nix b/pkgs/by-name/ve/venator/package.nix
index cac196dd2815..602ab1ba8c56 100644
--- a/pkgs/by-name/ve/venator/package.nix
+++ b/pkgs/by-name/ve/venator/package.nix
@@ -56,6 +56,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
+  # "Failed to create GBM buffer" on NVIDIA GPU and X11
+  # See https://github.com/tauri-apps/tauri/issues/9394
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      --set WEBKIT_DISABLE_COMPOSITING_MODE 1
+    )
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
