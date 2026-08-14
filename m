From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] metals: pass the packaged jre to child processes
Date: Fri, 14 Aug 2026 21:08:02 +0000
Message-ID: <552786.patch.72e875578092@nixpkgs.nixlore.dev>
In-Reply-To: <552786@nixpkgs.nixlore.dev>
References: <552786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552786/commits/72e875578092e5894129b9150cc55d364a36c47b
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

metals runs on the packaged jre but handed its children nothing, so the
build server and everything else it spawns picked up whatever jdk the
shell had - which made overriding jre look like it did nothing.

metals.javaHome still selects the jdk metals indexes and builds against.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/me/metals/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/metals/package.nix b/pkgs/by-name/me/metals/package.nix
index 1f46ab61b0a9..b676bf4bf151 100644
--- a/pkgs/by-name/me/metals/package.nix
+++ b/pkgs/by-name/me/metals/package.nix
@@ -27,9 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin
 
     makeWrapper ${jre}/bin/java $out/bin/metals \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME ${jre.home} \
       --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.Main"
 
     makeWrapper ${jre}/bin/java $out/bin/metals-mcp \
+      --prefix PATH : ${lib.makeBinPath [ jre ]} \
+      --set JAVA_HOME ${jre.home} \
       --add-flags "${extraJavaOpts} -cp $CLASSPATH scala.meta.metals.McpMain"
 
     runHook postInstall
