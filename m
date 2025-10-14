From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gprojector: fixed unreadable text on dark GTK themes
Date: Tue, 14 Oct 2025 13:35:31 +0000
Message-ID: <451953.patch.6752cf4aa80e@nixpkgs.nixlore.dev>
In-Reply-To: <451953@nixpkgs.nixlore.dev>
References: <451953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451953/commits/6752cf4aa80e9517938e5dc644d5456357163bea
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gprojector/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gprojector/package.nix b/pkgs/by-name/gp/gprojector/package.nix
index b0158b52b3c6..2c35def7c2ad 100644
--- a/pkgs/by-name/gp/gprojector/package.nix
+++ b/pkgs/by-name/gp/gprojector/package.nix
@@ -43,7 +43,10 @@ stdenvNoCC.mkDerivation rec {
     runHook preInstall
     mkdir -p $out/share
     cp -r $src/jars $out/share/java
-    makeWrapper ${jre}/bin/java $out/bin/gprojector --add-flags "-jar $out/share/java/G.Projector.jar" --add-flags "${extraJavaArgs}"
+    makeWrapper ${jre}/bin/java $out/bin/gprojector \
+      --add-flags "-jar $out/share/java/G.Projector.jar" \
+      --add-flags "${extraJavaArgs}" \
+      --set GTK_THEME 'Adwaita'
     runHook postInstall
   '';
 
