From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkDerivation: set strictDeps to test rebuilds (don't merge!)
Date: Fri, 10 Jul 2026 22:23:37 +0000
Message-ID: <540533.patch.619b22c124e3@nixpkgs.nixlore.dev>
In-Reply-To: <540533@nixpkgs.nixlore.dev>
References: <540533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540533/commits/619b22c124e33d8ed4d828da7c9953e068942b30
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 89d413931c1b..38b5b6b48a40 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -429,7 +429,7 @@ let
       doInstallCheck ? doCheckByDefault,
 
       # TODO(@Ericson2314): Make always true and remove / resolve #178468
-      strictDeps ? defaultStrictDeps,
+      strictDeps ? true,
 
       enableParallelBuilding ? enableParallelBuildingByDefault,
 
