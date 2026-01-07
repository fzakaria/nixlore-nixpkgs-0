From: "Holden Lucas" <8461253+HoldenLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mochi: 1.18.11 -> 1.20.7
Date: Wed, 07 Jan 2026 19:53:15 +0000
Message-ID: <477852.patch.6f74c9dd0293@nixpkgs.nixlore.dev>
In-Reply-To: <477852@nixpkgs.nixlore.dev>
References: <477852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477852/commits/6f74c9dd029341e1cdc40d5218c8cdf73386adce
X-GitHub-Login: HoldenLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mochi/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index 22b87f1a4e5d..8da8c8e3f8e9 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -10,14 +10,16 @@
 
 let
   pname = "mochi";
-  version = "1.18.11";
+  version = "1.20.7";
+
+  baseUrl = "https://download.mochi.cards/releases/";
 
   linux = appimageTools.wrapType2 rec {
     inherit pname version meta;
 
     src = fetchurl {
-      url = "https://mochi.cards/releases/Mochi-${version}.AppImage";
-      hash = "sha256-NQ591KtWQz8hlXPhV83JEwGm+Au26PIop5KVzsyZKp4=";
+      url = baseUrl + "Mochi-${version}.AppImage";
+      hash = "sha256-K8vOSOT2eAj8qwTlHaRCTbYg44FeGX2fnAEvknRIavA=";
     };
 
     appimageContents = appimageTools.extractType2 { inherit pname version src; };
@@ -36,8 +38,8 @@ let
     inherit pname version meta;
 
     src = fetchzip {
-      url = "https://mochi.cards/releases/Mochi-${version}.dmg";
-      hash = "sha256-5RM4eqHQoYfO5JiUH9ol+3XxOk4VX4ocE3Yia82sovI=";
+      url = baseUrl + "Mochi-${version}.dmg";
+      hash = "sha256-ptmT0zUUdTIT6wscuZxSA0d2SjPHncTv20K1Z2N6sW4=";
       stripRoot = false;
       nativeBuildInputs = [ _7zz ];
     };
