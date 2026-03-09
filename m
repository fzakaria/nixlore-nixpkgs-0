From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] ipscan: hardcode finalAttrs.pname
Date: Mon, 09 Mar 2026 01:51:34 +0000
Message-ID: <498095.patch.10e66b23694a@nixpkgs.nixlore.dev>
In-Reply-To: <498095@nixpkgs.nixlore.dev>
References: <498095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498095/commits/10e66b23694a53ec6425d41e5388ad1f6ca2fe8b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipscan/package.nix b/pkgs/by-name/ip/ipscan/package.nix
index 80e653ab3e63..c7e96021247a 100644
--- a/pkgs/by-name/ip/ipscan/package.nix
+++ b/pkgs/by-name/ip/ipscan/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     mkdir -p $out/share
-    cp usr/lib/ipscan/ipscan-linux64-${finalAttrs.version}.jar $out/share/${finalAttrs.pname}-${finalAttrs.version}.jar
+    cp usr/lib/ipscan/ipscan-linux64-${finalAttrs.version}.jar $out/share/ipscan-${finalAttrs.version}.jar
 
     makeWrapper ${jre}/bin/java $out/bin/ipscan \
       --prefix LD_LIBRARY_PATH : "$out/lib/:${
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
           glib
         ]
       }" \
-      --add-flags "-Xmx256m -cp $out/share/${finalAttrs.pname}-${finalAttrs.version}.jar:${swt}/jars/swt.jar net.azib.ipscan.Main"
+      --add-flags "-Xmx256m -cp $out/share/ipscan-${finalAttrs.version}.jar:${swt}/jars/swt.jar net.azib.ipscan.Main"
 
     install -D usr/share/applications/ipscan.desktop -t $out/share/applications/
     substituteInPlace $out/share/applications/ipscan.desktop --replace-fail "Exec=sh /usr/bin/ipscan" "Exec=ipscan"
