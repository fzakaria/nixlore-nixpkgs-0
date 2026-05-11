From: "Charlie" <charlie11cohen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] peergos: include runtime web assets
Date: Mon, 11 May 2026 05:10:00 +0000
Message-ID: <518930.patch.10304f9e79ae@nixpkgs.nixlore.dev>
In-Reply-To: <518930@nixpkgs.nixlore.dev>
References: <518930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518930/commits/10304f9e79ae49f67ceba8a3b33ebee8428e7b66
X-GitHub-Login: Chuccle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/peergos/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pe/peergos/package.nix b/pkgs/by-name/pe/peergos/package.nix
index 7bea384b5bf8..d50f5d9e2958 100644
--- a/pkgs/by-name/pe/peergos/package.nix
+++ b/pkgs/by-name/pe/peergos/package.nix
@@ -72,13 +72,19 @@ stdenv.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    install -Dvm644 server/Peergos.jar $out/share/java/peergos.jar
-    install -Dvm644 ${tweetnacl}/lib/libtweetnacl.so $out/native-lib/libtweetnacl.so
+    install -dm755 $out/share/peergos
+
+    install -Dvm644 server/Peergos.jar \
+      $out/share/peergos/peergos.jar
+
+    install -Dvm644 ${tweetnacl}/lib/libtweetnacl.so \
+      $out/native-lib/libtweetnacl.so
+
+    cp -R server/webroot $out/share/peergos/webroot
 
-    # --chdir as peergos expects to find `libtweetnacl.so` in `native-lib/`
     makeWrapper ${lib.getExe jre} $out/bin/peergos \
-      --chdir $out \
-      --add-flags "-Djava.library.path=native-lib -jar $out/share/java/peergos.jar"
+      --add-flags "-Djava.library.path=$out/native-lib" \
+      --add-flags "-jar $out/share/peergos/peergos.jar"
 
     runHook postInstall
   '';
