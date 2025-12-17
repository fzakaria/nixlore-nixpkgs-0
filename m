From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dragonfly-reverb: cleanup
Date: Wed, 17 Dec 2025 16:25:51 +0000
Message-ID: <471715.patch.9c26b9d0aa83@nixpkgs.nixlore.dev>
In-Reply-To: <471715@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715/commits/9c26b9d0aa834a1a6ee2b063f221e3257c2e39cc
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/dragonfly-reverb/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
index 613e3d9e4edc..ebab5b7e9357 100644
--- a/pkgs/by-name/dr/dragonfly-reverb/package.nix
+++ b/pkgs/by-name/dr/dragonfly-reverb/package.nix
@@ -8,14 +8,14 @@
   libx11,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dragonfly-reverb";
   version = "3.2.10";
 
   src = fetchFromGitHub {
     owner = "michaelwillis";
     repo = "dragonfly-reverb";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-YXJ4U5J8Za+DlXvp6QduvCHIVC2eRJ3+I/KPihCaIoY=";
     fetchSubmodules = true;
   };
@@ -54,6 +54,7 @@ stdenv.mkDerivation rec {
     description = "Hall-style reverb based on freeverb3 algorithms";
     maintainers = [ lib.maintainers.magnetophon ];
     license = lib.licenses.gpl3Plus;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
+    badPlatforms = [ lib.systems.inspect.patterns.isAarch ];
   };
-}
+})
