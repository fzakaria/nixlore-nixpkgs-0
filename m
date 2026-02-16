From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpp: fix build with GCC 15
Date: Mon, 16 Feb 2026 20:21:00 +0000
Message-ID: <491140.patch.25b84f994793@nixpkgs.nixlore.dev>
In-Reply-To: <491140@nixpkgs.nixlore.dev>
References: <491140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491140/commits/25b84f9947935dc7c8959ae27907153e88a3225b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream already fixed all issues, but backporting isn't feasible so
this will be fixed properly in the next release.

(cherry picked from commit 6eb1b27bbc571c5e614ad52429887c4adaa95399)
---
 pkgs/by-name/vp/vpp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vp/vpp/package.nix b/pkgs/by-name/vp/vpp/package.nix
index 303d805e93eb..cff8ef470e78 100644
--- a/pkgs/by-name/vp/vpp/package.nix
+++ b/pkgs/by-name/vp/vpp/package.nix
@@ -78,7 +78,8 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/src";
 
   enableParallelBuilding = true;
-  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-array-bounds -Wno-maybe-uninitialized";
+  # -Wno-incompatible-pointer-types can be removed in 26.02 (https://github.com/NixOS/nixpkgs/pull/479794)
+  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-array-bounds -Wno-maybe-uninitialized -Wno-incompatible-pointer-types";
 
   cmakeFlags = [
     "-DVPP_PLATFORM=default"
