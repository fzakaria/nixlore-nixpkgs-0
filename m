From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x11docker: 7.6.0-unstable-2024-04-04 -> 7.8.0
Date: Sat, 07 Mar 2026 16:30:11 +0000
Message-ID: <497617.patch.64fccee9ae3d@nixpkgs.nixlore.dev>
In-Reply-To: <497617@nixpkgs.nixlore.dev>
References: <497617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497617/commits/64fccee9ae3da2da5fab390b6936ffdc0fa69e7b
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mviereck/x11docker/compare/cb29a996597839239e482409b895353b1097ce3b...cb29a996597839239e482409b895353b1097ce3b
Signed-off-by: Dan Xin <davinci42.cn@gmail.com>
---
 pkgs/by-name/x1/x11docker/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/x1/x11docker/package.nix b/pkgs/by-name/x1/x11docker/package.nix
index b7a21a2fdeec..131a9be5a50b 100644
--- a/pkgs/by-name/x1/x11docker/package.nix
+++ b/pkgs/by-name/x1/x11docker/package.nix
@@ -25,14 +25,14 @@
   weston,
   xwayland,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "x11docker";
-  version = "7.6.0-unstable-2024-04-04";
+  version = "7.8.0";
   src = fetchFromGitHub {
     owner = "mviereck";
     repo = "x11docker";
-    rev = "cb29a996597839239e482409b895353b1097ce3b";
-    sha256 = "sha256-NYMr2XZ4m6uvuIGO+nzX2ksxtVLJL4zy/JebxeAvqD4=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mOxPNT6psRBTuTrMgASBTBr3dZzCSxanSkHKF84lmO8=";
   };
   nativeBuildInputs = [ makeWrapper ];
 
@@ -77,4 +77,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     mainProgram = "x11docker";
   };
-}
+})
