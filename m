From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] xchm: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:14:43 +0000
Message-ID: <600694.patch.a15fd3479708@nixpkgs.nixlore.dev>
In-Reply-To: <600694@nixpkgs.nixlore.dev>
References: <600694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600694/commits/a15fd3479708431e8290018d9a1d4c515c4e56ac
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xchm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/xc/xchm/package.nix b/pkgs/by-name/xc/xchm/package.nix
index 8759ab0eb9ed..030affecedb5 100644
--- a/pkgs/by-name/xc/xchm/package.nix
+++ b/pkgs/by-name/xc/xchm/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   wxwidgets_3_2,
   chmlib,
+  libintl,
   desktopToDarwinBundle,
 }:
 
@@ -19,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-83u13OINHH1poImsyi75mjRZTWu7nvhxKbnF29Cjk0c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoreconfHook
   ]
@@ -29,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     wxwidgets_3_2
     chmlib
+    libintl # NLS where libc has no gettext
   ];
 
   configureFlags = [ "--with-wx-prefix=${wxwidgets_3_2}" ];
