From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetube: 0.25.1 -> 0.25.2; pin electron version
Date: Thu, 13 Aug 2026 03:36:37 +0000
Message-ID: <552105.patch.8ea6c8382a4c@nixpkgs.nixlore.dev>
In-Reply-To: <552105@nixpkgs.nixlore.dev>
References: <552105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552105/commits/8ea6c8382a4cae87d557ff37a4c7b67a0fc42b32
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/FreeTubeApp/FreeTube/releases/tag/v0.25.2-beta
Diff:
https://github.com/FreeTubeApp/FreeTube/compare/v0.25.1-beta...v0.25.2-beta

Pinned electron to the same major version as specified in upstreams
pnpm-lock.yaml
(https://github.com/FreeTubeApp/FreeTube/blob/v0.25.2-beta/pnpm-lock.yaml)

(cherry picked from commit 1932e3cb3b79adef685033ef2321109536b8586c)
---
 pkgs/by-name/fr/freetube/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
index 10f8c8f1e7ea..af3894ffcf7c 100644
--- a/pkgs/by-name/fr/freetube/package.nix
+++ b/pkgs/by-name/fr/freetube/package.nix
@@ -12,24 +12,24 @@
   pnpm_10,
   makeShellWrapper,
   copyDesktopItems,
-  electron,
   darwin,
-
+  electron_42,
   nixosTests,
 }:
 let
   description = "Open Source YouTube app for privacy";
   pnpm = pnpm_10;
+  electron = electron_42;
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "freetube";
-  version = "0.25.1";
+  version = "0.25.2";
 
   src = fetchFromGitHub {
     owner = "FreeTubeApp";
     repo = "FreeTube";
     tag = "v${finalAttrs.version}-beta";
-    hash = "sha256-CQiwAoOJoAZpcDIwqcOfUAvJHLWTdj8fIInlR3qyjg8=";
+    hash = "sha256-A25I64GP4FRyP21W5QuVvrWpThyU7hDosO25vkIx0UY=";
   };
 
   __structuredAttrs = true;
@@ -58,7 +58,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-NWCgUjBuSeEl65mmAeJzOyIxCi2ha0Nr5qjOQq+CtMQ=";
+    hash = "sha256-1OnmJi4xCxMALAac4jnLOKg5N/t3pcHgM0AgvF1+DpM=";
   };
 
   nativeBuildInputs = [
