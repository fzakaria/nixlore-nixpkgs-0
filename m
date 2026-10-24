From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awstats: use hash, --replace-fail, add missing install hooks
Date: Sat, 24 Oct 2026 10:22:17 +0000
Message-ID: <578264.patch.73c26638b83c@nixpkgs.nixlore.dev>
In-Reply-To: <578264@nixpkgs.nixlore.dev>
References: <578264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578264/commits/73c26638b83cf50f8fbf74963a6341b82f8d257f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awstats/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awstats/package.nix b/pkgs/by-name/aw/awstats/package.nix
index f82d1512c3fb..6788ae22ee3b 100644
--- a/pkgs/by-name/aw/awstats/package.nix
+++ b/pkgs/by-name/aw/awstats/package.nix
@@ -11,12 +11,12 @@ perlPackages.buildPerlPackage rec {
 
   src = fetchurl {
     url = "mirror://sourceforge/awstats/awstats-${version}.tar.gz";
-    sha256 = "sha256-Pvdv+WxTmEd92KERNOJm5TikhwZ/aQajrIo4v9EcEeA=";
+    hash = "sha256-Pvdv+WxTmEd92KERNOJm5TikhwZ/aQajrIo4v9EcEeA=";
   };
 
   postPatch = ''
     substituteInPlace wwwroot/cgi-bin/awstats.pl \
-      --replace /usr/share/awstats/ "$out/wwwroot/cgi-bin/"
+      --replace-fail /usr/share/awstats/ "$out/wwwroot/cgi-bin/"
   '';
 
   outputs = [
@@ -52,6 +52,8 @@ perlPackages.buildPerlPackage rec {
   doCheck = false;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir "$out"
     mv wwwroot "$out/wwwroot"
     rm -r "$out/wwwroot/classes/src/"
@@ -65,6 +67,8 @@ perlPackages.buildPerlPackage rec {
     mkdir -p "$doc/share/doc"
     mv README.md docs/
     mv docs "$doc/share/doc/awstats"
+
+    runHook postInstall
   '';
 
   __structuredAttrs = true;
