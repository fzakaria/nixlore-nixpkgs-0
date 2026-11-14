From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xedit: use finalAttrs
Date: Sat, 14 Nov 2026 10:43:33 +0000
Message-ID: <588065.patch.b755a9af967f@nixpkgs.nixlore.dev>
In-Reply-To: <588065@nixpkgs.nixlore.dev>
References: <588065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588065/commits/b755a9af967f7d4d1e0c9cf2c8734a1137a607a8
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xedit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 2e129b019cc6..972e417ae656 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -12,7 +12,7 @@
   makeWrapper,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xedit";
   version = "1.2.5";
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "xorg/app";
     repo = "xedit";
-    rev = "${pname}-${version}";
+    tag = "${finalAttrs.pname}-${finalAttrs.version}";
     hash = "sha256-+nWtoqm+5ie2U5nFJRioftMkxJFNtws09kTelmWhqgA=";
   };
 
@@ -62,4 +62,4 @@ stdenv.mkDerivation rec {
     broken = stdenv.hostPlatform.isDarwin;
     mainProgram = "xedit";
   };
-}
+})
