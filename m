From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxyauth: fix 404
Date: Sat, 20 Jun 2026 11:10:54 +0000
Message-ID: <533585.patch.46d990fc0500@nixpkgs.nixlore.dev>
In-Reply-To: <533585@nixpkgs.nixlore.dev>
References: <533585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533585/commits/46d990fc050027c1a21f822b9327fb20dd044f2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b91aa6fb4bd708c249f02e83f8d39bf06ed7d3ac)
---
 pkgs/by-name/pr/proxyauth/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
index a624eb2f30df..3321b7138c78 100644
--- a/pkgs/by-name/pr/proxyauth/package.nix
+++ b/pkgs/by-name/pr/proxyauth/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchFromForgejo,
   rustPlatform,
   pkg-config,
   openssl,
@@ -13,10 +13,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxyauth";
   version = "0.8.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromForgejo {
+    domain = "git.proxyauth.app";
     owner = "ProxyAuth";
     repo = "ProxyAuth";
-    tag = finalAttrs.version;
+    rev = "13b353e4a8b34fc1736c834cfcaa9afe06e8abf8";
+    # Tags were not replicated from GitHub to git.proxyauth.app
     hash = "sha256-cVjD91tBCGyslLsYUSP1Gy7KuMQZDVxQXU7fQkWeWyM=";
   };
 
@@ -42,7 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Proxy Authentication Token - Fast authentication gateway for backend APIs";
-    homepage = "https://github.com/ProxyAuth/ProxyAuth";
+    homepage = "https://git.proxyauth.app/ProxyAuth/ProxyAuth";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ liberodark ];
     platforms = lib.platforms.linux;
