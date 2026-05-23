From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] eukleides: make tlDeps a function
Date: Sat, 23 May 2026 23:01:31 +0000
Message-ID: <523480.patch.7751dd9cbef5@nixpkgs.nixlore.dev>
In-Reply-To: <523480@nixpkgs.nixlore.dev>
References: <523480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523480/commits/7751dd9cbef559c85e4e684c7999a19cf81631a0
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eukleides/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/eu/eukleides/package.nix b/pkgs/by-name/eu/eukleides/package.nix
index f8ef0b20da27..91b9f6f4c7f5 100644
--- a/pkgs/by-name/eu/eukleides/package.nix
+++ b/pkgs/by-name/eu/eukleides/package.nix
@@ -9,7 +9,6 @@
   getopt,
   readline,
   texinfo,
-  texlive,
   versionCheckHook,
 }:
 
@@ -92,11 +91,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   # packages needed by euktoeps, euktopdf and eukleides.sty
-  passthru.tlDeps = with texlive; [
-    collection-pstricks
-    epstopdf
-    iftex
-    moreverb
+  passthru.tlDeps = ps: [
+    ps.collection-pstricks
+    ps.epstopdf
+    ps.iftex
+    ps.moreverb
   ];
 
   doInstallCheck = true;
