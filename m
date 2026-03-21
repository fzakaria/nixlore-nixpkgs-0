From: "Wong Ding Feng" <dingfengwong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aeron: 1.50.2 -> 1.54.0
Date: Sat, 21 Mar 2026 13:47:12 +0000
Message-ID: <501950.patch.38c9db636cf0@nixpkgs.nixlore.dev>
In-Reply-To: <501950@nixpkgs.nixlore.dev>
References: <501950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501950/commits/38c9db636cf0a01de3f80966a0d773deb49f0d3a
X-GitHub-Login: TomatoCream
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aeron/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aeron/package.nix b/pkgs/by-name/ae/aeron/package.nix
index 1f949476e33d..79c14be6611b 100644
--- a/pkgs/by-name/ae/aeron/package.nix
+++ b/pkgs/by-name/ae/aeron/package.nix
@@ -8,21 +8,21 @@
 
 let
   pname = "aeron";
-  version = "1.50.2";
+  version = "1.54.0";
   groupId = "io.aeron";
 
   aeronAll = fetchMavenArtifact {
     inherit groupId;
     inherit version;
     artifactId = "aeron-all";
-    hash = "sha256-+H43UbfLvDcjYS5VRYea8v5PA3/d8SPYivd/aasv4wQ=";
+    hash = "sha256-7tn61RB3ivVcacvltD3ce6dU95+NWSJoxj/DrZ0lcHs=";
   };
 
   aeronSamples = fetchMavenArtifact {
     inherit groupId;
     inherit version;
     artifactId = "aeron-samples";
-    hash = "sha256-mn07b6P8HcNuwRUcbzfXkCpP/7cPChZJVx5VbyT5xrw=";
+    hash = "sha256-DlvjcSjdL8WnL4SjnyODZPzt8nKIwzqPfStRr3F5KaA=";
   };
 
 in
@@ -57,6 +57,10 @@ stdenv.mkDerivation {
     function wrap {
       makeWrapper "${jdk17}/bin/java" "$out/bin/$1" \
         --add-flags "--add-opens java.base/sun.nio.ch=ALL-UNNAMED" \
+        --add-flags "--add-opens java.base/java.util.concurrent.atomic=ALL-UNNAMED" \
+        --add-flags "--add-opens java.base/jdk.internal.misc=ALL-UNNAMED" \
+        --add-flags "--add-opens java.base/java.util.zip=ALL-UNNAMED" \
+        --add-flags "--add-opens java.base/java.lang=ALL-UNNAMED" \
         --add-flags "--class-path ${aeronAll.jar}" \
         --add-flags "$2"
     }
