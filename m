From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/93] cbrowser: remove superflous usage of pname
Date: Tue, 05 May 2026 18:04:41 +0000
Message-ID: <516961.patch.4086943cec2e@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/4086943cec2ec14264de9d60c433ae73a56e85ff
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbrowser/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cb/cbrowser/package.nix b/pkgs/by-name/cb/cbrowser/package.nix
index 3c728b4ad5f4..ed3e3a6b354a 100644
--- a/pkgs/by-name/cb/cbrowser/package.nix
+++ b/pkgs/by-name/cb/cbrowser/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "0.8";
 
   src = fetchurl {
-    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
+    url = "mirror://sourceforge/cbrowser/cbrowser-${version}.tar.gz";
     sha256 = "1050mirjab23qsnq3lp3a9vwcbavmh9kznzjm7dr5vkx8b7ffcji";
   };
 
@@ -21,10 +21,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ tk ];
 
   installPhase = ''
-    mkdir -p $out/bin $out/share/${pname}-${version}
-    cp -R * $out/share/${pname}-${version}/
+    mkdir -p $out/bin $out/share/cbrowser-${version}
+    cp -R * $out/share/cbrowser-${version}/
 
-    makeWrapper $out/share/${pname}-${version}/cbrowser $out/bin/cbrowser \
+    makeWrapper $out/share/cbrowser-${version}/cbrowser $out/bin/cbrowser \
       --prefix PATH : ${tk}/bin
   '';
 
