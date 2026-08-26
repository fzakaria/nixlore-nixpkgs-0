From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tomlplusplus: only run checks on GNU platforms
Date: Wed, 26 Aug 2026 21:31:41 +0000
Message-ID: <556833.patch.63f77adfb19e@nixpkgs.nixlore.dev>
In-Reply-To: <556833@nixpkgs.nixlore.dev>
References: <556833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556833/commits/63f77adfb19ed13bb9783b61934f888db596b3e1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like locale related tests fail on platforms without glibc. Perhaps
this is an easy fix but I don't have enough experience with other libc
implementations.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/to/tomlplusplus/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 7d8286454fad..25ebae16d944 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  checkInputs = [
+  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isGnu [
     glibcLocales
   ];
 
@@ -49,9 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dbuild_examples=true"
   ];
 
-  # almost all tests fail on Darwin with the following exception:
+  # locale tests seem to only work with glibc
+  # darwin also fails the following:
   # libc++abi: terminating due to uncaught exception of type std::runtime_error: collate_byname<char>::collate_byname failed to construct for
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = stdenv.hostPlatform.isGnu;
 
   passthru = {
     updateScript = nix-update-script { };
