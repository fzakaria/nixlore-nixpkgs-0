From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liblinear: mark as unsupported for static platforms
Date: Tue, 02 Jun 2026 04:19:47 +0000
Message-ID: <526970.patch.21e35e6af8e4@nixpkgs.nixlore.dev>
In-Reply-To: <526970@nixpkgs.nixlore.dev>
References: <526970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526970/commits/21e35e6af8e41af4cb64c836211108cf549ec831
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream could rework their Makefile to support static linking,
but they have so far not expressed interest, given the lack of
response to the prototype PRs people have proposed that would
work towards that.
---
 pkgs/by-name/li/liblinear/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/liblinear/package.nix b/pkgs/by-name/li/liblinear/package.nix
index 646aa16435a1..a385dab29e7a 100644
--- a/pkgs/by-name/li/liblinear/package.nix
+++ b/pkgs/by-name/li/liblinear/package.nix
@@ -59,5 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
   };
 })
