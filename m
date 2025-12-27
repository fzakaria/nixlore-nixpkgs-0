From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lucky-commit: add iamanaws as maintainer
Date: Sat, 27 Dec 2025 23:43:35 +0000
Message-ID: <474668.patch.e2b0f8a9d779@nixpkgs.nixlore.dev>
In-Reply-To: <474668@nixpkgs.nixlore.dev>
References: <474668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474668/commits/e2b0f8a9d779579a356fb25f8e008d937730d13b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
(cherry picked from commit f5991695bb918d54249dd6790905c4e3c1bfce7e)
---
 pkgs/by-name/lu/lucky-commit/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/lu/lucky-commit/package.nix b/pkgs/by-name/lu/lucky-commit/package.nix
index fe3eb0cbef71..99fef8610c6a 100644
--- a/pkgs/by-name/lu/lucky-commit/package.nix
+++ b/pkgs/by-name/lu/lucky-commit/package.nix
@@ -7,15 +7,15 @@
   ocl-icd,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lucky-commit";
   version = "2.2.5";
 
   src = fetchFromGitHub {
     owner = "not-an-aardvark";
     repo = "lucky-commit";
-    rev = "v${version}";
-    sha256 = "sha256-pghc2lTI81/z1bPJ6P2bFPyZkM8pko0V7lqv9rUUxWM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-pghc2lTI81/z1bPJ6P2bFPyZkM8pko0V7lqv9rUUxWM=";
   };
 
   cargoHash = "sha256-zuWPkaYltxOOLaR6NTVkf1WbKzUQByml45jNL+e5UJ0=";
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
     description = "Change the start of your git commit hashes to whatever you want";
     homepage = "https://github.com/not-an-aardvark/lucky-commit";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "lucky_commit";
   };
-}
+})
