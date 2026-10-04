From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pam-reattach: modernize
Date: Sun, 04 Oct 2026 04:10:35 +0000
Message-ID: <570049.patch.8a0e0d0da2d9@nixpkgs.nixlore.dev>
In-Reply-To: <570049@nixpkgs.nixlore.dev>
References: <570049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570049/commits/8a0e0d0da2d9dc6efdf391d1b47116309e23cb3d
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pa/pam-reattach/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pa/pam-reattach/package.nix b/pkgs/by-name/pa/pam-reattach/package.nix
index 24a6cd38d18f..9148ed5a3c4a 100644
--- a/pkgs/by-name/pa/pam-reattach/package.nix
+++ b/pkgs/by-name/pa/pam-reattach/package.nix
@@ -6,20 +6,23 @@
   openpam,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pam_reattach";
   version = "1.3";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "fabianishere";
     repo = "pam_reattach";
-    rev = "v${version}";
-    sha256 = "1k77kxqszdwgrb50w7algj22pb4fy5b9649cjb08zq9fqrzxcbz7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5y/Wf8Yu4Y/AkiwRk1bxjqwrhHxUHQ7Kyo+3r3Gf58w=";
   };
 
   cmakeFlags = [
-    "-DCMAKE_OSX_ARCHITECTURES=${stdenv.hostPlatform.darwinArch}"
-    "-DENABLE_CLI=ON"
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+    (lib.cmakeBool "ENABLE_CLI" true)
   ];
 
   buildInputs = [ openpam ];
@@ -32,5 +35,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lockejan ];
     platforms = lib.platforms.darwin;
+    mainProgram = "reattach-to-session-namespace";
   };
-}
+})
