From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] helixnotes: fix pnpm hash
Date: Sun, 18 Oct 2026 01:11:20 +0000
Message-ID: <575457.patch.878f5538da77@nixpkgs.nixlore.dev>
In-Reply-To: <575457@nixpkgs.nixlore.dev>
References: <575457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575457/commits/878f5538da773daa3005b1004acedcc143f3da3f
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helixnotes/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helixnotes/package.nix b/pkgs/by-name/he/helixnotes/package.nix
index 2231538eeb10..84ed3e0edc5e 100644
--- a/pkgs/by-name/he/helixnotes/package.nix
+++ b/pkgs/by-name/he/helixnotes/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   cargo-tauri,
   pnpmConfigHook,
-  pnpm,
+  pnpm_11,
   nodejs,
   pkg-config,
   jq,
@@ -32,14 +32,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
+    pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-mwM4439o+j8C9XhSHh9QB3nMSVObxmQmbdoTeMs1bVc=";
+    hash = "sha256-xfzamKcryQIYBm+b3dul0lRK3O8+sLVF4vibVS3NWGU=";
   };
 
   nativeBuildInputs = [
     cargo-tauri.hook
     pnpmConfigHook
-    pnpm
+    pnpm_11
     nodejs
     pkg-config
     jq
