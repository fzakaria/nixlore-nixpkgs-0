From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ninjabrain-bot: force swing look&feel
Date: Thu, 17 Sep 2026 12:27:12 +0000
Message-ID: <564197.patch.5857c33329cf@nixpkgs.nixlore.dev>
In-Reply-To: <564197@nixpkgs.nixlore.dev>
References: <564197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564197/commits/5857c33329cf3c98f4bdbe55999711cb4164e5a4
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NBB struggles to launch and crashes at random when using the nixpkgs
openjdk, which seems to be caused by the GTK look&feel. Forcing it to
default to `MetalLookAndFeel` avoids those issues.

(cherry picked from commit a055eebe54c7ab2119c971360f8145ac54a1c707)
---
 pkgs/by-name/ni/ninjabrain-bot/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
index 4b6f7470286c..7c76f248c7d4 100644
--- a/pkgs/by-name/ni/ninjabrain-bot/package.nix
+++ b/pkgs/by-name/ni/ninjabrain-bot/package.nix
@@ -65,6 +65,7 @@ maven.buildMavenPackage (finalAttrs: {
     makeWrapperArgs=(
       --add-flags "-Dawt.useSystemAAFontSettings=on"
       --add-flags "-Dswing.aatext=true"
+      --add-flags "-Dswing.defaultlaf=javax.swing.plaf.metal.MetalLookAndFeel"
       --add-flags "-jar $out/share/java/ninjabrain-bot.jar"
     )
 
