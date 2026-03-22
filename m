From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elasticsearch7: switch to replace-fail
Date: Sun, 22 Mar 2026 14:16:05 +0000
Message-ID: <502221.patch.212d93489e16@nixpkgs.nixlore.dev>
In-Reply-To: <502221@nixpkgs.nixlore.dev>
References: <502221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502221/commits/212d93489e1614a0c171e05d3ce9e632c6af6b9a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elasticsearch7/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/elasticsearch7/package.nix b/pkgs/by-name/el/elasticsearch7/package.nix
index aa32fadec793..924cf8c50a08 100644
--- a/pkgs/by-name/el/elasticsearch7/package.nix
+++ b/pkgs/by-name/el/elasticsearch7/package.nix
@@ -36,11 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [ ./es-home-6.x.patch ];
 
   postPatch = ''
-    substituteInPlace bin/elasticsearch-env --replace \
+    substituteInPlace bin/elasticsearch-env --replace-fail \
       "ES_CLASSPATH=\"\$ES_HOME/lib/*\"" \
       "ES_CLASSPATH=\"$out/lib/*\""
 
-    substituteInPlace bin/elasticsearch-cli --replace \
+    substituteInPlace bin/elasticsearch-cli --replace-fail \
       "ES_CLASSPATH=\"\$ES_CLASSPATH:\$ES_HOME/\$additional_classpath_directory/*\"" \
       "ES_CLASSPATH=\"\$ES_CLASSPATH:$out/\$additional_classpath_directory/*\""
   '';
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     chmod +x $out/bin/*
 
     substituteInPlace $out/bin/elasticsearch \
-      --replace 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
+      --replace-fail 'bin/elasticsearch-keystore' "$out/bin/elasticsearch-keystore"
 
     wrapProgram $out/bin/elasticsearch \
       --prefix PATH : "${
