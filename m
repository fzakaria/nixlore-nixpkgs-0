From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] sony-dump: fix cross compile
Date: Fri, 11 Sep 2026 18:46:28 +0000
Message-ID: <562365.patch.6f4ce9642183@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/6f4ce96421833bb5d981ea68701fe18895dce744
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/so/sony-dump/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sony-dump/package.nix b/pkgs/by-name/so/sony-dump/package.nix
index e03733258208..63358188a698 100644
--- a/pkgs/by-name/so/sony-dump/package.nix
+++ b/pkgs/by-name/so/sony-dump/package.nix
@@ -19,13 +19,18 @@ stdenv.mkDerivation {
 
   prePatch = ''
     tar -xzf ${zlib.src}
-    mv ${zlib.name} zlib
+    mv zlib-* zlib
   '';
 
   patches = [
     ./0001-Fix-makefile.patch
   ];
 
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "STRIP=${stdenv.cc.targetPrefix}strip"
+  ];
+
   installPhase = ''
     runHook preInstall
     install -Dm555 sony_dump -t $out/bin
