From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sub-store: 2.42.5 -> 2.44.5
Date: Fri, 06 Nov 2026 13:45:53 +0000
Message-ID: <584021.patch.63e99154b0a2@nixpkgs.nixlore.dev>
In-Reply-To: <584021@nixpkgs.nixlore.dev>
References: <584021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584021/commits/63e99154b0a200eb4a0dde1dc33e8eb701d9f4e6
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sub-store/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index 12c1a6884f94..1b43ef6fb15d 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -16,13 +16,13 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.42.5";
+  version = "2.44.5";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-JP5cwINQfdXK4JySCSJEDyG6dHlyXI4Nx3BWQ5Rj2ko=";
+    hash = "sha256-Z4iFVoW4+zRfVkJ8wVmnUWmCGzeT9tFiUgfRlGnEtWQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
@@ -32,6 +32,12 @@ buildNpmPackage (finalAttrs: {
     pnpm
   ];
 
+  postPatch = ''
+    substituteInPlace pnpm-lock.yaml \
+      --replace-fail 'resolution: {tarball: https://github.com/Delusions6515/shoutrrr-ts/releases/download/v0.2.0/shoutrrr-ts-0.2.0.tgz}' \
+        'resolution: {integrity: sha512-K/Cj26Dbg1epa163VfprhsP50aFmGTi71ocI9ch0uSZFdUr+P11bgLGdk88bX2w/w/nlwm8jZJ5dCugfYhqDUw==, tarball: https://github.com/Delusions6515/shoutrrr-ts/releases/download/v0.2.0/shoutrrr-ts-0.2.0.tgz}'
+  '';
+
   npmDeps = null;
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
@@ -39,10 +45,11 @@ buildNpmPackage (finalAttrs: {
       version
       src
       sourceRoot
+      postPatch
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-EhLZOQGjc3A3wLsJyeV9P0woAewK8GWpQnyIRIYVgB8=";
+    hash = "sha256-KPH5h9ofuyu0PZlSSE0PjI/0yYFTKs72Q10h0y+KF74=";
   };
 
   npmConfigHook = pnpmConfigHook;
