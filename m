From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wlock: 0-unstable-2024-09-13 -> 1.0
Date: Tue, 04 Nov 2025 17:18:15 +0000
Message-ID: <458530.patch.8bf0dabc0ec8@nixpkgs.nixlore.dev>
In-Reply-To: <458530@nixpkgs.nixlore.dev>
References: <458530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458530/commits/8bf0dabc0ec81aa0157f330011af25ae0b48f8a6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wlock/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wl/wlock/package.nix b/pkgs/by-name/wl/wlock/package.nix
index b6870e7fd0ff..b9001a86d369 100644
--- a/pkgs/by-name/wl/wlock/package.nix
+++ b/pkgs/by-name/wl/wlock/package.nix
@@ -9,16 +9,16 @@
   libxkbcommon,
   wayland-scanner,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wlock";
-  version = "0-unstable-2024-09-13";
+  version = "1.0";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "sewn";
     repo = "wlock";
-    rev = "be975445fa0da7252f8e13b610c518dd472652d0";
-    hash = "sha256-Xt7Q51RhFG+UXYukxfORIhc4Df86nxtpDhAhaSmI38A=";
+    tag = finalAttrs.version;
+    hash = "sha256-vbGrePrZN+IWwzwoNUzMHmb6k9nQbRLVZmbWIAsYneY=";
   };
 
   postPatch = ''
@@ -52,4 +52,4 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ fliegendewurst ];
     mainProgram = "wlock";
   };
-}
+})
