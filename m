From: "Andrew Donnellan" <andrew@donnellan.id.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixiecore: Fix preBuild hook check for go-modules vs main build stages
Date: Sat, 09 May 2026 15:47:21 +0000
Message-ID: <518424.patch.15ede44c2992@nixpkgs.nixlore.dev>
In-Reply-To: <518424@nixpkgs.nixlore.dev>
References: <518424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518424/commits/15ede44c29929ca7888162f8f9d86c57bccc277a
X-GitHub-Login: ajdlinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The preBuild hook is invoked in both stages of the two-stage Go package
build process, i.e. both the main derivation and the intermediate
pixiecore-go-modules derivation.

On x86_64, we rebuild ipxe in the preBuild hook, but this must only be
done in the main build phase. In the go-modules phase, the build fails
as we don't have xz as an input.

The hook detects which phase it's in by grepping NIX_CFLAGS_COMPILE for
"xz", and compiling ipxe if there is a match.

Unfortunately, this fails if the string "xz" appears anywhere else in
NIX_CFLAGS_COMPILE, which can happen if, for example, cc-wrapper adds an
include directory from a derivation whose hash includes xz, e.g.:

  -isystem /nix/store/fcn7j45ia0vf1x6cjbmmff725xza1l4b-libxcrypt-4.5.2/include

When this happens, the hook will incorrectly try to build ipxe in the
go-modules stage, and the build will fail:

  util/zbin.c:7:10: fatal error: lzma.h: No such file or directory
  7 | #include <lzma.h>
    |          ^~~~~~~~
  compilation terminated.
  make[2]: *** [Makefile.housekeeping:1451: util/zbin32] Error 1

Fix this by checking whether the derivation name contains "go-modules"
instead, which should be more reliable.

Closes: #518420 ("Build failure: pixiecore")
Signed-off-by: Andrew Donnellan <andrew@donnellan.id.au>
---
 pkgs/by-name/pi/pixiecore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pixiecore/package.nix b/pkgs/by-name/pi/pixiecore/package.nix
index 80d1a95bc6cd..cde52e890e33 100644
--- a/pkgs/by-name/pi/pixiecore/package.nix
+++ b/pkgs/by-name/pi/pixiecore/package.nix
@@ -48,7 +48,7 @@ buildGoModule rec {
   env.NIX_CFLAGS_COMPILE = toString [ "-Wno-error" ];
   preBuild = lib.optionalString rebuildIpxe ''
     # don't run in our go-modules phase but only in the normal build phase
-    if echo $NIX_CFLAGS_COMPILE | grep -q xz; then
+    if echo "$name" | grep -qv go-modules; then
       rm -rf ./third_party/ipxe
       cp -r ${ipxe.src} ./third_party/ipxe
       chmod -R u+w ./third_party/ipxe
