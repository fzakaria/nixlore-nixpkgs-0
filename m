From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] openblas: enable strictDeps
Date: Tue, 24 Nov 2026 14:47:06 +0000
Message-ID: <592606.patch.3b4b854f7e02@nixpkgs.nixlore.dev>
In-Reply-To: <592606@nixpkgs.nixlore.dev>
References: <592606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592606/commits/3b4b854f7e023838d6f98a1fcb9382a6273b9f5e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/openblas/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 89ad14774c9f..6ead13420802 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -242,6 +242,8 @@ stdenv.mkDerivation (finalAttrs: {
     buildPackages.stdenv.cc
   ];
 
+  strictDeps = true;
+
   cmakeFlags = [
     (lib.cmakeFeature "TARGET" config.TARGET)
     (lib.cmakeBool "DYNAMIC_ARCH" config.DYNAMIC_ARCH)
