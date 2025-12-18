From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] keycloak.plugins: throw on unsupported platforms
Date: Thu, 18 Dec 2025 23:39:46 +0000
Message-ID: <472219.patch.3d00fdf5d729@nixpkgs.nixlore.dev>
In-Reply-To: <472219@nixpkgs.nixlore.dev>
References: <472219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472219/commits/3d00fdf5d7290167b3d351152d7a9a3700d3b79a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keycloak/keycloak-discord/default.nix     | 3 ++-
 pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
index 7e43e863d8bb..0e85c71c99a7 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-discord/default.nix
@@ -24,7 +24,8 @@ maven.buildMavenPackage rec {
         "x86_64-linux" = "sha256-uhm++MGgTN32/xbHNd+Z3Hes9Q5tl8ztIQ92LxMWKjg=";
       };
     in
-    mvnHashes.${stdenv.hostPlatform.system};
+    mvnHashes.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix b/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
index 2b7e478215d9..7ae12fc8023a 100644
--- a/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
+++ b/pkgs/by-name/ke/keycloak/keycloak-metrics-spi/default.nix
@@ -24,7 +24,8 @@ maven.buildMavenPackage rec {
         "x86_64-linux" = "sha256-oHMkzXHR4mETH6VsxhFuap3AcjvTXytNkKlLY/mzT3g=";
       };
     in
-    mvnHashes.${stdenv.hostPlatform.system};
+    mvnHashes.${stdenv.hostPlatform.system}
+      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
 
   installPhase = ''
     runHook preInstall
