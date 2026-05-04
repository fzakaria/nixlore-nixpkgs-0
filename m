From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libwebm: allow static build
Date: Mon, 04 May 2026 09:35:44 +0000
Message-ID: <516400.patch.e9a77a7cfeee@nixpkgs.nixlore.dev>
In-Reply-To: <516400@nixpkgs.nixlore.dev>
References: <516400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516400/commits/e9a77a7cfeee23175726ab6e0b10abf2f5259e57
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libwebm/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libwebm/package.nix b/pkgs/by-name/li/libwebm/package.nix
index c2660df0aa0e..0ba8f021897d 100644
--- a/pkgs/by-name/li/libwebm/package.nix
+++ b/pkgs/by-name/li/libwebm/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   cmake,
   nix-update-script,
+
+  isStatic ? stdenv.hostPlatform.isStatic,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!isStatic))
   ];
 
   passthru.updateScript = nix-update-script {
