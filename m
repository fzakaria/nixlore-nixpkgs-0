From: "c3n21" <nonno.felice69uwu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fix(sonarlint-ls): fix analyzers path
Date: Sun, 16 Nov 2025 15:30:33 +0000
Message-ID: <462269.patch.6b9955467ca4@nixpkgs.nixlore.dev>
In-Reply-To: <462269@nixpkgs.nixlore.dev>
References: <462269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462269/commits/6b9955467ca4994708d6016bcacf4644e06b01c4
X-GitHub-Login: c3n21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonarlint-ls/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sonarlint-ls/package.nix b/pkgs/by-name/so/sonarlint-ls/package.nix
index 7cdeed81fb4a..5e4641635503 100644
--- a/pkgs/by-name/so/sonarlint-ls/package.nix
+++ b/pkgs/by-name/so/sonarlint-ls/package.nix
@@ -49,7 +49,7 @@ maven.buildMavenPackage rec {
 
     makeWrapper ${jre_headless}/bin/java $out/bin/sonarlint-ls \
       --add-flags "-jar $out/share/sonarlint-ls.jar" \
-      --add-flags "-analyzers $(ls -1 $out/share/plugins | tr '\n' ' ')"
+      --add-flags "-analyzers $(find $out/share/plugins/ -type f -name '*.jar' | sort | tr '\n' ' ')"
 
     runHook postInstall
   '';
