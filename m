From: "azban" <me@azban.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serious-sam-class-vulkan: fix build with xcb build input
Date: Sun, 22 Mar 2026 08:18:54 +0000
Message-ID: <502139.patch.a5ac52f97f50@nixpkgs.nixlore.dev>
In-Reply-To: <502139@nixpkgs.nixlore.dev>
References: <502139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502139/commits/a5ac52f97f50f898343d5d7225fde031ae7fda13
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was failing because vulkan-headers now requires xcb headers to be imported.
---
 pkgs/by-name/se/serious-sam-classic-vulkan/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix b/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
index 48d47f5c5d05..6de0cc5233fc 100644
--- a/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
+++ b/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
@@ -1,4 +1,5 @@
 {
+  libxcb,
   serious-sam-classic,
   vulkan-headers,
   vulkan-loader,
@@ -11,7 +12,10 @@ serious-sam-classic.overrideAttrs (oldAttrs: {
     hash = "sha256-fnWJOmgaW4/PfrmXiN7qodHEXc96/AZCbUo3dwelY6s=";
   };
 
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ vulkan-headers ];
+  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
+    libxcb
+    vulkan-headers
+  ];
 
   buildInputs = oldAttrs.buildInputs ++ [ vulkan-loader ];
 })
