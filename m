From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nabi: fix build
Date: Mon, 04 May 2026 13:40:16 +0000
Message-ID: <516514.patch.51e2e2249554@nixpkgs.nixlore.dev>
In-Reply-To: <516514@nixpkgs.nixlore.dev>
References: <516514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516514/commits/51e2e2249554f7c96500b71187beaad19938ac60
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nabi/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/na/nabi/package.nix b/pkgs/by-name/na/nabi/package.nix
index 4b3c4595c879..1097a4f92d65 100644
--- a/pkgs/by-name/na/nabi/package.nix
+++ b/pkgs/by-name/na/nabi/package.nix
@@ -7,6 +7,7 @@
   libhangul,
   autoconf,
   automake,
+  gettext,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     autoconf
     automake
+    gettext
   ];
 
   buildInputs = [
@@ -33,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs ./autogen.sh
+    substituteInPlace ./autogen.sh --replace-fail "autopoint" "autopoint --force"
+    substituteInPlace ./autogen.sh --replace-fail "aclocal" "aclocal -I m4"
   '';
 
   preConfigure = ''
