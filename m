From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rapids-cmake: add tests via rapids-logger
Date: Fri, 09 Oct 2026 02:31:51 +0000
Message-ID: <571958.patch.4c7719655812@nixpkgs.nixlore.dev>
In-Reply-To: <571958@nixpkgs.nixlore.dev>
References: <571958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571958/commits/4c771965581248c6e930a4a4b37f9c749cb5a597
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ra/rapids-cmake/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/rapids-cmake/package.nix b/pkgs/by-name/ra/rapids-cmake/package.nix
index ea7ae6a9892c..fd115bedbe5a 100644
--- a/pkgs/by-name/ra/rapids-cmake/package.nix
+++ b/pkgs/by-name/ra/rapids-cmake/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchFromGitHub,
   cpm-cmake,
+  rapids-logger,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -43,13 +44,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   setupHook = ./setup-hook.sh;
   env.cpm = cpm-cmake;
 
+  passthru.tests = {
+    # presumably if the rapids-logger cmake check works then
+    # rapids-cmake is installed correctly
+    inherit (rapids-logger.tests) cmake-config;
+  };
+
   meta = {
     description = "CMake modules shared across RAPIDS projects";
     homepage = "https://github.com/rapidsai/rapids-cmake";
     changelog = "https://github.com/rapidsai/rapids-cmake/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
-    teams = [ lib.teams.cuda ];
     platforms = lib.platforms.all;
   };
 })
