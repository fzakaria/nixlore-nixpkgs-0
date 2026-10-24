From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] serious-sam-classic-vulkan: Add missing build dependencies
Date: Sat, 24 Oct 2026 19:13:23 +0000
Message-ID: <578446.patch.8e4232f8cf8f@nixpkgs.nixlore.dev>
In-Reply-To: <578446@nixpkgs.nixlore.dev>
References: <578446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578446/commits/8e4232f8cf8f78f811f6e806d89913348e94a244
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/serious-sam-classic-vulkan/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix b/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
index 6de0cc5233fc..a17369fdfdf8 100644
--- a/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
+++ b/pkgs/by-name/se/serious-sam-classic-vulkan/package.nix
@@ -1,4 +1,5 @@
 {
+  libx11,
   libxcb,
   serious-sam-classic,
   vulkan-headers,
@@ -12,10 +13,10 @@ serious-sam-classic.overrideAttrs (oldAttrs: {
     hash = "sha256-fnWJOmgaW4/PfrmXiN7qodHEXc96/AZCbUo3dwelY6s=";
   };
 
-  nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [
+  buildInputs = oldAttrs.buildInputs ++ [
     libxcb
     vulkan-headers
+    vulkan-loader
+    libx11.dev
   ];
-
-  buildInputs = oldAttrs.buildInputs ++ [ vulkan-loader ];
 })
