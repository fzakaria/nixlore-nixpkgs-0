From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cpm-cmake: correctly install CPM_<version>.cmake
Date: Fri, 09 Oct 2026 01:26:52 +0000
Message-ID: <571943.patch.dd06d5b85990@nixpkgs.nixlore.dev>
In-Reply-To: <571943@nixpkgs.nixlore.dev>
References: <571943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571943/commits/dd06d5b85990b754114b306cd62f7ccdd974e778
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/cp/cpm-cmake/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cp/cpm-cmake/package.nix b/pkgs/by-name/cp/cpm-cmake/package.nix
index f332b44c1ca5..1b3f036c3643 100644
--- a/pkgs/by-name/cp/cpm-cmake/package.nix
+++ b/pkgs/by-name/cp/cpm-cmake/package.nix
@@ -9,10 +9,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cpm-cmake";
   version = "0.43.2";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "cpm-cmake";
     repo = "cpm.cmake";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ZmGM2UziK3zB4uszfJYhYvJGSDD7aF+F32yi+1ETebU=";
   };
 
@@ -29,6 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     mkdir -p $out/share/{,doc/}cpm
     install -Dm644 cmake/CPM.cmake $out/share/cpm/CPM.cmake
+    ln -s CPM.cmake $out/share/cpm/CPM_${finalAttrs.version}.cmake
     install -Dm644 README.md CONTRIBUTING.md $out/share/doc/cpm/
 
     runHook postInstall
