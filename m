From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickhouse-cpp: remove unused attrs
Date: Mon, 09 Nov 2026 03:48:12 +0000
Message-ID: <585252.patch.5fb4512ff534@nixpkgs.nixlore.dev>
In-Reply-To: <585252@nixpkgs.nixlore.dev>
References: <585252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585252/commits/5fb4512ff534bdbfdb2a33f0dbf635e38f75d978
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a library, and abseil-cpp being in propagatedBuildInputs is
all that is needed.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cl/clickhouse-cpp/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse-cpp/package.nix b/pkgs/by-name/cl/clickhouse-cpp/package.nix
index ad1add71644b..0924bb1bc114 100644
--- a/pkgs/by-name/cl/clickhouse-cpp/package.nix
+++ b/pkgs/by-name/cl/clickhouse-cpp/package.nix
@@ -20,9 +20,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-szvRPqj2xarzGTVyycPlSTJkWSxwLO4EKXADS1DpO7Q=";
   };
 
-  flattenPackagesPrefix = "absl_";
-  flattenPcLookupDir = "${abseil-cpp}/lib/pkgconfig";
-
   nativeBuildInputs = [
     cmake
   ];
@@ -52,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ jlesquembre ];
     inherit (finalAttrs) pkgConfigModules;
-    mainProgram = "clickhouse-cpp";
     platforms = lib.platforms.all;
   };
 })
