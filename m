From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxyauth: 0.8.0 -> 1.0.3
Date: Sun, 23 Aug 2026 08:40:05 +0000
Message-ID: <555674.patch.fd2edaf4168e@nixpkgs.nixlore.dev>
In-Reply-To: <555674@nixpkgs.nixlore.dev>
References: <555674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555674/commits/fd2edaf4168ebce66dd946c5dab24dc8f8952282
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxyauth/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/proxyauth/package.nix b/pkgs/by-name/pr/proxyauth/package.nix
index d1706a6b94b3..7c45b8e92e0c 100644
--- a/pkgs/by-name/pr/proxyauth/package.nix
+++ b/pkgs/by-name/pr/proxyauth/package.nix
@@ -5,24 +5,26 @@
   pkg-config,
   openssl,
   nettle,
+  libmysqlclient,
+  libpq,
+  cacert,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxyauth";
-  version = "0.8.0";
+  version = "1.0.3";
 
   src = fetchFromForgejo {
     domain = "git.proxyauth.app";
     owner = "ProxyAuth";
     repo = "ProxyAuth";
-    rev = "13b353e4a8b34fc1736c834cfcaa9afe06e8abf8";
-    # Tags were not replicated from GitHub to git.proxyauth.app
-    hash = "sha256-cVjD91tBCGyslLsYUSP1Gy7KuMQZDVxQXU7fQkWeWyM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hdLkDM1xNqQnaTKcBDRzLCc0hocHiIwLNPxIEU2MYIE=";
   };
 
-  cargoHash = "sha256-YhFOh60D014Tb/Gi3u+tpmXbaaIFIB5HU4X8rhWPV40=";
+  cargoHash = "sha256-IwIOlo5OyjvQBhgUZiRJy7fiNQshMgMHcl9MA6ju1h8=";
 
   nativeBuildInputs = [
     pkg-config
@@ -31,11 +33,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     openssl
     nettle
+    libmysqlclient
+    libpq
   ];
 
   __structuredAttrs = true;
   strictDeps = true;
 
+  nativeCheckInputs = [
+    cacert
+  ];
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
