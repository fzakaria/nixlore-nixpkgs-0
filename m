From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rpcsvc-proto: enable strictDeps, structuredAttrs, modernize
Date: Wed, 09 Dec 2026 22:54:07 +0000
Message-ID: <600073.patch.5d15842715ad@nixpkgs.nixlore.dev>
In-Reply-To: <600073@nixpkgs.nixlore.dev>
References: <600073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600073/commits/5d15842715ada8812601bf9ea8ec580fc1b37528
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcsvc-proto/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/rp/rpcsvc-proto/package.nix b/pkgs/by-name/rp/rpcsvc-proto/package.nix
index 770ebfc799b6..42ba1aaed8ed 100644
--- a/pkgs/by-name/rp/rpcsvc-proto/package.nix
+++ b/pkgs/by-name/rp/rpcsvc-proto/package.nix
@@ -15,8 +15,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "thkukuk";
     repo = "rpcsvc-proto";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-DEXzSSmjMeMsr1PoU/ljaY+6b4COUU2Z8MJkGImsgzk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DEXzSSmjMeMsr1PoU/ljaY+6b4COUU2Z8MJkGImsgzk=";
   };
 
   patches = [
@@ -36,19 +36,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  strictDeps = true;
+
   env.RPCGEN_CPP = "${stdenv.cc.targetPrefix}cpp";
 
   postPatch = ''
     # replace fallback cpp with the target prefixed cpp
     substituteInPlace rpcgen/rpc_main.c \
-      --replace 'CPP = "cpp"' \
-                'CPP = "${targetPackages.stdenv.cc.targetPrefix}cpp"'
+      --replace-fail 'CPP = "cpp"' \
+                     'CPP = "${targetPackages.stdenv.cc.targetPrefix}cpp"'
   ''
   + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     substituteInPlace rpcsvc/Makefile.am \
-      --replace '$(top_builddir)/rpcgen/rpcgen' '${buildPackages.rpcsvc-proto}/bin/rpcgen'
+      --replace-fail '$(top_builddir)/rpcgen/rpcgen' '${buildPackages.rpcsvc-proto}/bin/rpcgen'
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/thkukuk/rpcsvc-proto";
     description = "This package contains rpcsvc proto.x files from glibc, which are missing in libtirpc";
