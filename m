From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] scanmem: modernize
Date: Thu, 09 Oct 2025 09:33:25 +0000
Message-ID: <450226.patch.deac8e70e74f@nixpkgs.nixlore.dev>
In-Reply-To: <450226@nixpkgs.nixlore.dev>
References: <450226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450226/commits/deac8e70e74f451fef3f45953aed09bfcb0085ad
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scanmem/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sc/scanmem/package.nix b/pkgs/by-name/sc/scanmem/package.nix
index 21dd7593c252..cdfa36491f18 100644
--- a/pkgs/by-name/sc/scanmem/package.nix
+++ b/pkgs/by-name/sc/scanmem/package.nix
@@ -11,15 +11,15 @@
   readline,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "scanmem";
   version = "0.17";
 
   src = fetchFromGitHub {
     owner = "scanmem";
     repo = "scanmem";
-    rev = "v${version}";
-    sha256 = "17p8sh0rj8yqz36ria5bp48c8523zzw3y9g8sbm2jwq7sc27i7s9";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-SZ94BNMHcynq0uglP/j/QxTEELmrqJjN+NgjmQHU6J4=";
   };
 
   patches = [
@@ -55,11 +55,11 @@ stdenv.mkDerivation rec {
     runHook postFixup
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/scanmem/scanmem";
     description = "Memory scanner for finding and poking addresses in executing processes";
     maintainers = [ ];
-    platforms = platforms.linux;
-    license = licenses.gpl3;
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3Plus;
   };
-}
+})
