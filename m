From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] vde2: remove obsolete Darwin workaround
Date: Sat, 04 Apr 2026 06:39:38 +0000
Message-ID: <506518.patch.42c772cf00d3@nixpkgs.nixlore.dev>
In-Reply-To: <506518@nixpkgs.nixlore.dev>
References: <506518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506518/commits/42c772cf00d3b5064336427973a61f4cb68acde6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vde2/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/vd/vde2/package.nix b/pkgs/by-name/vd/vde2/package.nix
index 89b52452767e..707389c8b11f 100644
--- a/pkgs/by-name/vd/vde2/package.nix
+++ b/pkgs/by-name/vd/vde2/package.nix
@@ -30,10 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   # https://github.com/virtualsquare/vde-2/commit/fedcb99c5f44c397f459ed0951a8fba4f4effb73
   env.NIX_CFLAGS_COMPILE = "-std=gnu17";
 
-  preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
-    MACOSX_DEPLOYMENT_TARGET=10.16
-  '';
-
   nativeBuildInputs = [ autoreconfHook ];
 
   buildInputs = [
