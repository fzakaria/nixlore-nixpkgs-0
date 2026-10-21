From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgbm: enable structuredAttrs, modernize
Date: Wed, 21 Oct 2026 21:35:12 +0000
Message-ID: <577029.patch.7b636cc04d5d@nixpkgs.nixlore.dev>
In-Reply-To: <577029@nixpkgs.nixlore.dev>
References: <577029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577029/commits/7b636cc04d5d02c946ac1e4fac135c8f6aaf6fee
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/gbm.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/mesa/gbm.nix b/pkgs/development/libraries/mesa/gbm.nix
index 6f9b56157253..99a181380226 100644
--- a/pkgs/development/libraries/mesa/gbm.nix
+++ b/pkgs/development/libraries/mesa/gbm.nix
@@ -15,7 +15,7 @@
 let
   common = import ./common.nix { inherit lib fetchFromGitLab; };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mesa-libgbm";
 
   # We don't use the versions from common.nix, because libgbm is a world rebuild,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
-    rev = "mesa-${version}";
+    tag = "mesa-${finalAttrs.version}";
     hash = "sha256-W2Ud9wmiIuDYMnFj8sK2SGAI1WayMCtdj7/7od/1Ql4=";
   };
 
@@ -64,5 +64,7 @@ stdenv.mkDerivation rec {
     python3Packages.pyyaml
   ];
 
+  __structuredAttrs = true;
+
   inherit (common) meta;
-}
+})
