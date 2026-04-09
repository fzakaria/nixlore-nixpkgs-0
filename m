From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openclaw: fix broken symlink cleanup in installPhase
Date: Thu, 09 Apr 2026 19:42:57 +0000
Message-ID: <508414.patch.08a8389f959b@nixpkgs.nixlore.dev>
In-Reply-To: <508414@nixpkgs.nixlore.dev>
References: <508414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508414/commits/08a8389f959b3715ba9f569e207b1326465a7fde
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The -lname '/build/*' pattern didn't match the actual sandbox path
(/nix/var/nix/builds/...). Use $NIX_BUILD_TOP instead.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/op/openclaw/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index ce8300f339b3..420867cd233b 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -102,7 +102,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # Remove broken symlinks created by pnpm workspace linking in extensions
     find $libdir/extensions -xtype l -delete
     # Remove symlinks pointing back to the build sandbox
-    find $libdir/dist/extensions -type l -lname '/build/*' -delete
+    find $libdir/dist/extensions -type l -lname "$NIX_BUILD_TOP/*" -delete
 
     makeWrapper ${lib.getExe nodejs_22} $out/bin/openclaw \
       --add-flags "$libdir/dist/index.js" \
