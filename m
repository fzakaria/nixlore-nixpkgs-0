From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mesa-gl-headers: enable structuredAttrs, use finalAttrs, tag
Date: Wed, 21 Oct 2026 21:23:47 +0000
Message-ID: <577024.patch.6ec76e2cd3d5@nixpkgs.nixlore.dev>
In-Reply-To: <577024@nixpkgs.nixlore.dev>
References: <577024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577024/commits/6ec76e2cd3d549cb97146f901dcfe3a20508f2a8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mesa/headers.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/mesa/headers.nix b/pkgs/development/libraries/mesa/headers.nix
index 230ca2685e1a..6acee85e27b1 100644
--- a/pkgs/development/libraries/mesa/headers.nix
+++ b/pkgs/development/libraries/mesa/headers.nix
@@ -12,7 +12,7 @@ let
     "include/EGL/eglmesaext.h"
   ];
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "mesa-gl-headers";
 
   # These are a bigger rebuild and don't change often, so keep them separate.
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "mesa";
     repo = "mesa";
-    rev = "mesa-${version}";
+    tag = "mesa-${finalAttrs.version}";
     hash = "sha256-UlI+6OMUj5F6uVAw+Mg2wOZrjfdRq73d1qufaXVI/go";
   };
 
@@ -38,5 +38,7 @@ stdenv.mkDerivation rec {
 
   passthru = { inherit headers; };
 
+  __structuredAttrs = true;
+
   inherit (common) meta;
-}
+})
