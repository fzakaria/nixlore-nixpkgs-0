From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] replace: use substituteInPlace, not sed
Date: Wed, 09 Dec 2026 20:18:42 +0000
Message-ID: <600007.patch.b8f430c53d58@nixpkgs.nixlore.dev>
In-Reply-To: <600007@nixpkgs.nixlore.dev>
References: <600007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600007/commits/b8f430c53d58f65ed23ed17500344999cdd295aa
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using sed to build a package that's "dedicated to everyone who hates
sed" just seems wrong.

Not to mention the fact that using `type -P mv` to find the path to the
`mv` binary breaks cross-compilation, since it'll find the build
machine's `mv` rather than the host machine's version.
---
 pkgs/by-name/re/replace/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/replace/package.nix b/pkgs/by-name/re/replace/package.nix
index 058e2c6e66ac..a7ec2e1be7db 100644
--- a/pkgs/by-name/re/replace/package.nix
+++ b/pkgs/by-name/re/replace/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  coreutils,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,7 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preBuild = ''
-    sed -e "s@/bin/mv@$(type -P mv)@" -i replace.h
+    substituteInPlace replace.h \
+        --replace-fail '/bin/mv' ${lib.getExe' coreutils "mv"}
   '';
 
   preInstall = "mkdir -p $out/share/man";
