From: "Pascal Jungblut" <pascal.jungblut@guardsquare.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vcpkg-tool: fix compatibility with BSD install
Date: Wed, 01 Apr 2026 21:52:42 +0000
Message-ID: <505834.patch.1bf01fe6e5dc@nixpkgs.nixlore.dev>
In-Reply-To: <505834@nixpkgs.nixlore.dev>
References: <505834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505834/commits/1bf01fe6e5dcdfaf35ad38df1766c78101a63ac2
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since #502715 the build fails on Darwin, since its `install` behaves
differently.

Use an explicit cp and chmod instead. This is only needed because of the
stdin trick.
---
 pkgs/by-name/vc/vcpkg-tool/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
index 59e618a9cf55..ac2ff66c2876 100644
--- a/pkgs/by-name/vc/vcpkg-tool/package.nix
+++ b/pkgs/by-name/vc/vcpkg-tool/package.nix
@@ -172,7 +172,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = lib.optionalString doWrap ''
     mv "$out/bin/vcpkg" "$out/bin/.vcpkg-wrapped"
-    printf "%s" "$vcpkgWrapper" | install -Dm555 /dev/stdin "$out/bin/vcpkg"
+    printf "%s" "$vcpkgWrapper" > "$out/bin/vcpkg"
+    chmod 555 "$out/bin/vcpkg"
   '';
 
   passthru.tests = lib.optionalAttrs doWrap {
