From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] vencord: combine overridden attributes for fetchPnpmDeps
Date: Thu, 18 Dec 2025 14:21:35 +0000
Message-ID: <472040.patch.1ff8d84b8926@nixpkgs.nixlore.dev>
In-Reply-To: <472040@nixpkgs.nixlore.dev>
References: <472040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472040/commits/1ff8d84b8926dae01332a29c18bb0f37019bcb44
X-GitHub-Login: Guruk13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchPnpmDeps` accepts all kinds of attributes, so overriding them is
almost never necessary.

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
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
