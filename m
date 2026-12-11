From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] pngnq: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:08:41 +0000
Message-ID: <600690.patch.144695e60abb@nixpkgs.nixlore.dev>
In-Reply-To: <600690@nixpkgs.nixlore.dev>
References: <600690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600690/commits/144695e60abb5497e11dad0c21e9d5cc1b9997c4
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pngnq/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pn/pngnq/package.nix b/pkgs/by-name/pn/pngnq/package.nix
index 31f84b116df1..a9f6d5801af9 100644
--- a/pkgs/by-name/pn/pngnq/package.nix
+++ b/pkgs/by-name/pn/pngnq/package.nix
@@ -20,10 +20,17 @@ stdenv.mkDerivation (finalAttrs: {
     ./missing-includes.patch
   ];
 
+  postPatch = ''
+    substituteInPlace src/Makefile.in \
+      --replace-fail "libpng-config" "${lib.getExe' (lib.getDev libpng) "libpng-config"}"
+  '';
+
   env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error=incompatible-pointer-types"
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libpng
