From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] guglielmo: modernise
Date: Tue, 09 Dec 2025 03:32:45 +0000
Message-ID: <469165.patch.38d70a9e126c@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/38d70a9e126ce5b3d3e589427e942ba9d3ec672e
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guglielmo/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gu/guglielmo/package.nix b/pkgs/by-name/gu/guglielmo/package.nix
index 513c244f6ca8..b16b3393064a 100644
--- a/pkgs/by-name/gu/guglielmo/package.nix
+++ b/pkgs/by-name/gu/guglielmo/package.nix
@@ -15,15 +15,15 @@
   portaudio,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "guglielmo";
   version = "0.5";
 
   src = fetchFromGitHub {
     owner = "marcogrecopriolo";
     repo = "guglielmo";
-    rev = "v${version}";
-    sha256 = "sha256-W+KTwtxbTDrtONmkw95gXT28n3k9KS364WOzLLJdGLM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W+KTwtxbTDrtONmkw95gXT28n3k9KS364WOzLLJdGLM=";
   };
 
   postInstall = ''
@@ -53,12 +53,12 @@ stdenv.mkDerivation rec {
     patchelf --add-rpath "${airspy}/lib:${rtl-sdr}/lib" $out/bin/.guglielmo-wrapped
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Qt based FM / Dab tuner";
     mainProgram = "guglielmo";
     homepage = "https://github.com/marcogrecopriolo/guglielmo";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.markuskowa ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.markuskowa ];
+    platforms = lib.platforms.linux;
   };
-}
+})
