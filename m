From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] redisinsight: add update script
Date: Fri, 21 Aug 2026 16:55:29 +0000
Message-ID: <555140.patch.1385aad47fe0@nixpkgs.nixlore.dev>
In-Reply-To: <555140@nixpkgs.nixlore.dev>
References: <555140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555140/commits/1385aad47fe0ed4aa0de97d5875e7ddd81470b0b
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a7ef79dfd6a4643879798ffe98303f95a060a132)
---
 pkgs/by-name/re/redisinsight/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/re/redisinsight/package.nix b/pkgs/by-name/re/redisinsight/package.nix
index 3ebe00915933..bcb266e98190 100644
--- a/pkgs/by-name/re/redisinsight/package.nix
+++ b/pkgs/by-name/re/redisinsight/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   fetchYarnDeps,
   makeDesktopItem,
+  nix-update-script,
 
   copyDesktopItems,
   dart-sass,
@@ -172,6 +173,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--custom-dep"
+      "baseOfflineCache"
+      "--custom-dep"
+      "innerOfflineCache"
+      "--custom-dep"
+      "apiOfflineCache"
+    ];
+  };
+
   meta = {
     description = "Developer GUI for Redis";
     homepage = "https://github.com/redis/RedisInsight";
