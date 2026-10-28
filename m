From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redis: 8.8.3 -> 8.8.4
Date: Wed, 28 Oct 2026 21:12:36 +0000
Message-ID: <580235.patch.f9aab981761e@nixpkgs.nixlore.dev>
In-Reply-To: <580235@nixpkgs.nixlore.dev>
References: <580235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580235/commits/f9aab981761e187d104ac4960321c39c5291ed2b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/redis/redis/releases/tag/8.8.4

diff: https://github.com/redis/redis/compare/8.8.3...8.8.4
---
 pkgs/by-name/re/redis/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/re/redis/package.nix b/pkgs/by-name/re/redis/package.nix
index 2dcacfd43deb..7446d32a7839 100644
--- a/pkgs/by-name/re/redis/package.nix
+++ b/pkgs/by-name/re/redis/package.nix
@@ -27,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "redis";
-  version = "8.8.3";
+  version = "8.8.4";
 
   src = fetchFromGitHub {
     owner = "redis";
     repo = "redis";
     tag = finalAttrs.version;
-    hash = "sha256-AN2tkDJGUwvFL9rwBkyWxvvt5j0AGtVg08shyrOMdmI=";
+    hash = "sha256-VKIBSFx5cwTQ+kiPih8FIbjqUjQjYEapnY+9wi+8wDE=";
   };
 
   patches = lib.optional useSystemJemalloc (fetchpatch2 {
@@ -41,14 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A9qp+PWQRuNy/xmv9KLM7/XAyL7Tzkyn0scpVCGngcc=";
   });
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # The path `/Library/...` isn't available in the build sandbox. The package `apple-sdk`
-    # can provide that functionality for us.
-    substituteInPlace src/modules/Makefile modules/vector-sets/Makefile tests/modules/Makefile \
-      --replace-fail '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk/usr/lib' \
-        '${apple-sdk.sdkroot}/usr/lib'
-  '';
-
   nativeBuildInputs = [
     pkg-config
     which
