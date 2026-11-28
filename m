From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basalt-monado: modernize
Date: Sat, 28 Nov 2026 21:04:58 +0000
Message-ID: <594715.patch.1d5adebf2c02@nixpkgs.nixlore.dev>
In-Reply-To: <594715@nixpkgs.nixlore.dev>
References: <594715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594715/commits/1d5adebf2c020917d5f7c13431448bb8e26e0abf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ba/basalt-monado/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
index 28092a12c1c7..5a0059bbbae5 100644
--- a/pkgs/by-name/ba/basalt-monado/package.nix
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation {
   pname = "basalt-monado";
   version = "0-unstable-2025-09-25";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "mateosss";
@@ -47,6 +50,9 @@ stdenv.mkDerivation {
     cmake
     kdePackages.extra-cmake-modules
     pkg-config
+  ]
+  ++ lib.optionals enableCuda [
+    cudaPackages.cuda_nvcc
   ];
 
   buildInputs = [
@@ -64,9 +70,6 @@ stdenv.mkDerivation {
     opencv'.cxxdev
     onetbb
     libx11
-  ]
-  ++ lib.optionals enableCuda [
-    cudaPackages.cuda_nvcc
   ];
 
   cmakeFlags = [
