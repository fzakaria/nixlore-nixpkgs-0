From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] urdfdom: use finalAttrs and tag
Date: Sun, 31 Aug 2025 05:57:11 +0000
Message-ID: <438811.patch.128eba8a55e7@nixpkgs.nixlore.dev>
In-Reply-To: <438811@nixpkgs.nixlore.dev>
References: <438811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438811/commits/128eba8a55e73f8d43e17bcea1773a31c4f70c81
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ur/urdfdom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ur/urdfdom/package.nix b/pkgs/by-name/ur/urdfdom/package.nix
index 642800118c50..d6ac13964164 100644
--- a/pkgs/by-name/ur/urdfdom/package.nix
+++ b/pkgs/by-name/ur/urdfdom/package.nix
@@ -10,14 +10,14 @@
   urdfdom-headers,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "urdfdom";
   version = "5.0.2";
 
   src = fetchFromGitHub {
     owner = "ros";
     repo = "urdfdom";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-Df7njCd1W373R2XU6Jh15HlfFHhHM+ErivGiK/95Aak=";
   };
 
@@ -44,4 +44,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ lopsided98 ];
     platforms = platforms.all;
   };
-}
+})
