From: "Moritz Andrich" <moritz.rumpf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] quarkus: fix build failure
Date: Sat, 28 Nov 2026 09:08:53 +0000
Message-ID: <594512.patch.841c409df544@nixpkgs.nixlore.dev>
In-Reply-To: <594512@nixpkgs.nixlore.dev>
References: <594512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594512/commits/841c409df544fb2f4a84371f78b07968814074d6
X-GitHub-Login: MoritzR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix build .#quarkus would fail trying to find the path to ./lib/...
---
 pkgs/by-name/qu/quarkus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
index dd122120bdd1..46399e16ca6a 100644
--- a/pkgs/by-name/qu/quarkus/package.nix
+++ b/pkgs/by-name/qu/quarkus/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/{lib,bin}
-    cp ./lib/quarkus-cli-${finalAttrs.version}-runner.jar $out/lib
+    cp "$src" "$out/lib/quarkus-cli-${finalAttrs.version}-runner.jar"
 
     makeWrapper ${jdk_headless}/bin/java $out/bin/quarkus \
           --add-flags "-classpath $out/lib/quarkus-cli-${finalAttrs.version}-runner.jar" \
