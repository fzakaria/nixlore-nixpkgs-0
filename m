From: "Andrew Benbow" <andrew.benbow@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnustep-back: allow patches for gershwin
Date: Thu, 27 Aug 2026 00:50:20 +0000
Message-ID: <556875.patch.2939bcd0413e@nixpkgs.nixlore.dev>
In-Reply-To: <556875@nixpkgs.nixlore.dev>
References: <556875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556875/commits/2939bcd0413e0d84e38b284d34df353884680352
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-back/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index 0682ff350431..6a223566fdfa 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -3,12 +3,14 @@
   clangStdenv,
   fetchzip,
   cairo,
+  fetchpatch,
   fontconfig,
   freetype,
   gnustep-gui,
   libxft,
   libxmu,
   pkg-config,
+  withGershwinPatches ? false,
   wrapGNUstepAppsHook,
 }:
 
@@ -34,6 +36,19 @@ clangStdenv.mkDerivation (finalAttrs: {
     libxmu
   ];
 
+  patches = lib.optionals withGershwinPatches [
+    (fetchpatch {
+      name = "inter-bold.patch";
+      url = "https://raw.githubusercontent.com/gershwin-desktop/gershwin-developer/54f56923a7c47fc721c51e6195369a98f5e55661/Library/Patches/libs-back/inter-bold.patch";
+      sha256 = "sha256-jau7Npjy/aGfBK3SC0ub/ZJS2oz3rUIeUPZZaks5nho=";
+    })
+    (fetchpatch {
+      name = "net-wm-pid.patch";
+      url = "https://raw.githubusercontent.com/gershwin-desktop/gershwin-developer/5983da933e19dc6c84498501314cde0310961c73/Library/Patches/libs-back/net-wm-pid.patch";
+      sha256 = "sha256-hB6NobYKZIlhR728TDObU8CN/6Slzf7DawPHicZfE4o=";
+    })
+  ];
+
   propagatedBuildInputs = [ gnustep-gui ];
 
   meta = {
