From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensubdiv: reduce max build core count even more
Date: Sat, 25 Jul 2026 12:09:30 +0000
Message-ID: <545585.patch.1dee618901fe@nixpkgs.nixlore.dev>
In-Reply-To: <545585@nixpkgs.nixlore.dev>
References: <545585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545585/commits/1dee618901fe4842a17c1e6a4aed0fffe8f03ea9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit the linked issue in a high parallel builder under heavy load.
---
 pkgs/by-name/op/opensubdiv/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opensubdiv/package.nix b/pkgs/by-name/op/opensubdiv/package.nix
index ed7e9e9d0b3e..69cc30f7b2b3 100644
--- a/pkgs/by-name/op/opensubdiv/package.nix
+++ b/pkgs/by-name/op/opensubdiv/package.nix
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild =
     let
-      maxBuildCores = 16;
+      maxBuildCores = 12;
     in
     lib.optionalString cudaSupport ''
       # https://github.com/PixarAnimationStudios/OpenSubdiv/issues/1313
