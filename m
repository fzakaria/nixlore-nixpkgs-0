From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flite: enable strictDeps, structuredAttrs, use tag
Date: Fri, 04 Dec 2026 17:29:27 +0000
Message-ID: <597579.patch.77effab416a8@nixpkgs.nixlore.dev>
In-Reply-To: <597579@nixpkgs.nixlore.dev>
References: <597579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597579/commits/77effab416a8959275ca769380a72551cf2deb4e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flite/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flite/package.nix b/pkgs/by-name/fl/flite/package.nix
index 9c3b7078489a..5ae217635bc4 100644
--- a/pkgs/by-name/fl/flite/package.nix
+++ b/pkgs/by-name/fl/flite/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "festvox";
     repo = "flite";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Tq5pyg3TiQt8CPqGXTyLOaGgaeLTmPp+Duw3+2VAF9g=";
   };
 
@@ -55,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     .${audioBackend} or (throw "${audioBackend} is not a supported backend!")
   );
 
+  strictDeps = true;
+
   configureFlags = [
     "--enable-shared"
   ]
@@ -74,6 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Small, fast run-time speech synthesis engine";
     homepage = "http://www.festvox.org/flite/";
