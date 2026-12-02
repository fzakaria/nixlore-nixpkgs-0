From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] packr: unbreak on darwin
Date: Wed, 02 Dec 2026 07:37:34 +0000
Message-ID: <596464.patch.0f7354ba6e59@nixpkgs.nixlore.dev>
In-Reply-To: <596464@nixpkgs.nixlore.dev>
References: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464/commits/0f7354ba6e59bd68db581996ce17612dd3e22812
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/pa/packr/package.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/by-name/pa/packr/package.nix b/pkgs/by-name/pa/packr/package.nix
index 13515c290387..e2efa5434ae1 100644
--- a/pkgs/by-name/pa/packr/package.nix
+++ b/pkgs/by-name/pa/packr/package.nix
@@ -1,5 +1,4 @@
 {
-  stdenv,
   buildGoModule,
   fetchFromGitHub,
   lib,
@@ -31,14 +30,6 @@ let
       homepage = "https://github.com/gobuffalo/packr";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ mmahut ];
-
-      # golang.org/x/sys needs to be updated due to:
-      #
-      #   https://github.com/golang/go/issues/49219
-      #
-      # but this package is no longer maintained.
-      #
-      broken = stdenv.hostPlatform.isDarwin;
     };
   };
   p1 = buildGoModule rec {
@@ -63,14 +54,6 @@ let
       homepage = "https://github.com/gobuffalo/packr";
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ mmahut ];
-
-      # golang.org/x/sys needs to be updated due to:
-      #
-      #   https://github.com/golang/go/issues/49219
-      #
-      # but this package is no longer maintained.
-      #
-      broken = stdenv.hostPlatform.isDarwin;
     };
   };
 in
