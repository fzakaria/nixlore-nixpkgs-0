From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chafa: enable structuredAttrs, use --replace-fail
Date: Mon, 17 Aug 2026 13:25:07 +0000
Message-ID: <553658.patch.cc83da71e4ca@nixpkgs.nixlore.dev>
In-Reply-To: <553658@nixpkgs.nixlore.dev>
References: <553658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553658/commits/cc83da71e4ca4331c75896a5c650a970810ce19e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chafa/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index f77e5e66f7fb..2a145af02630 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.18.2";
   pname = "chafa";
 
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [ ./xmlcatalog_patch.patch ];
 
   preConfigure = ''
-    substituteInPlace ./autogen.sh --replace pkg-config '$PKG_CONFIG'
+    substituteInPlace ./autogen.sh --replace-fail pkg-config '$PKG_CONFIG'
     NOCONFIGURE=1 ./autogen.sh
   '';
 
