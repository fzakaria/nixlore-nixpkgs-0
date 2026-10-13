From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logisim-evolution: fix on non-reparenting compositors
Date: Tue, 13 Oct 2026 17:32:11 +0000
Message-ID: <573697.patch.e5a55a4d0c35@nixpkgs.nixlore.dev>
In-Reply-To: <573697@nixpkgs.nixlore.dev>
References: <573697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573697/commits/e5a55a4d0c3522b0727817e306e9155e895d5f23
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logisim-evolution/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logisim-evolution/package.nix b/pkgs/by-name/lo/logisim-evolution/package.nix
index 6d8e73e7d2c6..f4bb5aa5b950 100644
--- a/pkgs/by-name/lo/logisim-evolution/package.nix
+++ b/pkgs/by-name/lo/logisim-evolution/package.nix
@@ -50,7 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/bin
-    makeWrapper ${jre}/bin/java $out/bin/logisim-evolution --add-flags "-jar $src"
+    makeWrapper ${jre}/bin/java $out/bin/logisim-evolution \
+      --add-flags "-jar $src" \
+      --set _JAVA_AWT_WM_NONREPARENTING 1
     install -Dm444 ${icon} $out/share/icons/hicolor/scalable/apps/logisim-evolution.svg
 
     runHook postInstall
