From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unocss-language-server: fix duplicate buildPhase
Date: Sun, 11 Jan 2026 13:21:54 +0000
Message-ID: <479027.patch.9d82d8bd2d51@nixpkgs.nixlore.dev>
In-Reply-To: <479027@nixpkgs.nixlore.dev>
References: <479027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479027/commits/9d82d8bd2d51b7fd0a595315ba256090bf69bd4d
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unocss-language-server/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/un/unocss-language-server/package.nix b/pkgs/by-name/un/unocss-language-server/package.nix
index 62b26241675a..b28a05931321 100644
--- a/pkgs/by-name/un/unocss-language-server/package.nix
+++ b/pkgs/by-name/un/unocss-language-server/package.nix
@@ -34,11 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-  buildPhase = ''
-    runHook preBuild
-    
+
     pnpm run build
-    
+
     runHook postBuild
   '';
 
