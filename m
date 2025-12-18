From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] vencord: combine overridden attributes for fetchPnpmDeps
Date: Thu, 18 Dec 2025 13:09:47 +0000
Message-ID: <472017.patch.619a6c06eb4c@nixpkgs.nixlore.dev>
In-Reply-To: <472017@nixpkgs.nixlore.dev>
References: <472017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472017/commits/619a6c06eb4c0ca130b62ca592ffdb1696005978
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchPnpmDeps` accepts all kinds of attributes, so overriding them is
almost never necessary.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 53b2a63a25d5847f778fa95eeb820f6571e5445d)
---
 pkgs/by-name/ve/vencord/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 3fc05a8b92c4..dff8ccb349e8 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -35,14 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '"@types/react": "18.3.1"' '"@types/react": "19.0.12"'
   '';
 
-  pnpmDeps =
-    (fetchPnpmDeps {
-      inherit (finalAttrs) pname src;
-      pnpm = pnpm_10;
-      fetcherVersion = 2;
-      hash = "sha256-M9yZxBtuZg5KwG2Sli+f6Ionwccq7F7tI8/FnP1iObA=";
-    }).overrideAttrs
-      { inherit (finalAttrs) patches postPatch; };
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      src
+      patches
+      postPatch
+      ;
+    pnpm = pnpm_10;
+    fetcherVersion = 2;
+    hash = "sha256-M9yZxBtuZg5KwG2Sli+f6Ionwccq7F7tI8/FnP1iObA=";
+  };
 
   nativeBuildInputs = [
     git
