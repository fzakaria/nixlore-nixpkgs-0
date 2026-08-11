From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scenefx: add default version alias that was forgot in https://github.com/NixOS/nixpkgs/pull/539969
Date: Tue, 11 Aug 2026 23:36:34 +0000
Message-ID: <551672.patch.cfaa3dd0a5ff@nixpkgs.nixlore.dev>
In-Reply-To: <551672@nixpkgs.nixlore.dev>
References: <551672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551672/commits/cfaa3dd0a5ff4cf14079f16e766d22c290635134
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the above pr just removed the scenefx attribute from nixpkgs and replaced it with scenefx_0_{4,5}, which breaks attribute set backwards compatibility. The fix would either be a slowly deprecating alias in pkgs/top-level/aliases.nix or a permanent alias for the default version. I chose the latter.
---
 pkgs/development/libraries/scenefx/default.nix | 4 +++-
 pkgs/top-level/all-packages.nix                | 1 +
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/scenefx/default.nix b/pkgs/development/libraries/scenefx/default.nix
index b6ecb7a9c080..de3618403a86 100644
--- a/pkgs/development/libraries/scenefx/default.nix
+++ b/pkgs/development/libraries/scenefx/default.nix
@@ -88,7 +88,7 @@ let
     });
 
 in
-{
+rec {
   scenefx_0_4 = generic {
     version = "0.4.1";
     hash = "sha256-XD5EcquaHBg5spsN06fPHAjVCb1vOMM7oxmjZZ/PxIE=";
@@ -101,4 +101,6 @@ in
     wlroots = wlroots_0_20;
     extraBuildInputs = [ lcms2 ];
   };
+
+  scenefx = scenefx_0_5;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 506c38f1bc91..dcf27c89b3c0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8864,6 +8864,7 @@ with pkgs;
   inherit (callPackages ../development/libraries/scenefx { })
     scenefx_0_4
     scenefx_0_5
+    scenefx
     ;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
