From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shishi: set strictDeps
Date: Sun, 12 Apr 2026 11:02:37 +0000
Message-ID: <509236.patch.13b448d737bc@nixpkgs.nixlore.dev>
In-Reply-To: <509236@nixpkgs.nixlore.dev>
References: <509236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509236/commits/13b448d737bc9bad27a90daeed7f7b12224511ce
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shishi/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix
index 7b826ca7bba0..bf07955faa96 100644
--- a/pkgs/by-name/sh/shishi/package.nix
+++ b/pkgs/by-name/sh/shishi/package.nix
@@ -30,7 +30,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    libgcrypt
+    pkg-config
+  ];
+
   buildInputs = [
     libgcrypt
     libgpg-error
@@ -79,6 +83,8 @@ stdenv.mkDerivation (finalAttrs: {
     -e 's,\(-ltasn1\),-L${libtasn1.out}/lib \1,'
   '';
 
+  strictDeps = true;
+
   meta = {
     homepage = "https://www.gnu.org/software/shishi/";
     description = "Implementation of the Kerberos 5 network security system";
