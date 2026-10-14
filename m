From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sub-store: 2.22.26 -> 2.42.3
Date: Wed, 14 Oct 2026 07:57:32 +0000
Message-ID: <573925.patch.dc9dd238662a@nixpkgs.nixlore.dev>
In-Reply-To: <573925@nixpkgs.nixlore.dev>
References: <573925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573925/commits/dc9dd238662a1cd70fe47518ff34114947260114
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 253184ffae8f232ae3c3a2eaaba2fc831337ddcd)
---
 pkgs/by-name/su/sub-store/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/sub-store/package.nix b/pkgs/by-name/su/sub-store/package.nix
index b10934940882..a8cdf01be38e 100644
--- a/pkgs/by-name/su/sub-store/package.nix
+++ b/pkgs/by-name/su/sub-store/package.nix
@@ -3,7 +3,7 @@
   buildNpmPackage,
   fetchFromGitHub,
 
-  pnpm_10_latest,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   makeBinaryWrapper,
@@ -12,17 +12,17 @@
   nodejs,
 }:
 let
-  pnpm = pnpm_10_latest;
+  pnpm = pnpm_11;
 in
 buildNpmPackage (finalAttrs: {
   pname = "sub-store";
-  version = "2.22.26";
+  version = "2.42.3";
 
   src = fetchFromGitHub {
     owner = "sub-store-org";
     repo = "Sub-Store";
     tag = finalAttrs.version;
-    hash = "sha256-EDYPDLB4oKAcArim9xIeyH4ijrRa4tTa2elfDaOpBfk=";
+    hash = "sha256-xiWmZ3iCmMUqY7v6Vbs6ksKTZVpKNkWK7Z5o6nTrfsE=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
@@ -41,8 +41,8 @@ buildNpmPackage (finalAttrs: {
       sourceRoot
       ;
     inherit pnpm;
-    fetcherVersion = 3;
-    hash = "sha256-4RFzky/KaRSNvBizH717KtiwavO+KB69AwPKAAnTmh4=";
+    fetcherVersion = 4;
+    hash = "sha256-EhLZOQGjc3A3wLsJyeV9P0woAewK8GWpQnyIRIYVgB8=";
   };
 
   npmConfigHook = pnpmConfigHook;
