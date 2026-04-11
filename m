From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] vde2: remove obsolete Darwin workaround
Date: Sat, 11 Apr 2026 09:40:53 +0000
Message-ID: <508917.patch.ee94a3bb51e1@nixpkgs.nixlore.dev>
In-Reply-To: <508917@nixpkgs.nixlore.dev>
References: <508917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508917/commits/ee94a3bb51e11105ee9a332624b658355bc1dc64
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42c772cf00d3b5064336427973a61f4cb68acde6)
---
 pkgs/by-name/vd/vde2/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/vd/vde2/package.nix b/pkgs/by-name/vd/vde2/package.nix
index 7f25ae266986..663f4e9547ea 100644
--- a/pkgs/by-name/vd/vde2/package.nix
+++ b/pkgs/by-name/vd/vde2/package.nix
@@ -26,10 +26,6 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
-    MACOSX_DEPLOYMENT_TARGET=10.16
-  '';
-
   nativeBuildInputs = [ autoreconfHook ];
 
   buildInputs = [
