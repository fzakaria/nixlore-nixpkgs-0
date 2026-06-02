From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] portfolio: avoid double wrapping
Date: Tue, 02 Jun 2026 10:04:06 +0000
Message-ID: <527074.patch.10862a05ae10@nixpkgs.nixlore.dev>
In-Reply-To: <527074@nixpkgs.nixlore.dev>
References: <527074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527074/commits/10862a05ae10b860e16546b29a6142a4594771a3
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portfolio/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index c445d9de9a4b..8d226c10fa24 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -69,6 +69,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     imagemagick
   ];
 
+  dontWrapGApps = true;
+
   dontConfigure = true;
   dontBuild = true;
 
@@ -115,6 +117,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     rm -rf $out/portfolio/configuration/org.eclipse.equinox.source
 
     makeWrapper $out/portfolio/PortfolioPerformance $out/bin/portfolio \
+      "''${gappsWrapperArgs[@]}" \
       --prefix LD_LIBRARY_PATH : "${runtimeLibs}" \
       --prefix PATH : ${lib.makeBinPath [ jre ]} \
       --set JAVA_HOME "${jre}"
