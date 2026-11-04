From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio-server: 3.11.0 -> 3.12.0
Date: Wed, 04 Nov 2026 19:58:55 +0000
Message-ID: <583305.patch.507890abf022@nixpkgs.nixlore.dev>
In-Reply-To: <583305@nixpkgs.nixlore.dev>
References: <583305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583305/commits/507890abf022d92611ee9736bdb8267fbb5034fb
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio-server/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index a6e8de47fa90..5830bff21dba 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -11,6 +11,9 @@
   pkg-config,
   openssl,
   cacert,
+  aws-lc,
+  sqlcipher,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (
@@ -31,7 +34,7 @@ rustPlatform.buildRustPackage (
 
         pnpm = pnpm_10;
         fetcherVersion = 3;
-        hash = "sha256-R439wJLsUyynpRItoa+x4AbTD3KG4qEaDIWnmVHvsMk=";
+        hash = "sha256-dANScS7oUFj5+f+q1R+mGkl+OTQO1h6TwuFhLgitq0Q=";
       };
 
       nativeBuildInputs = [
@@ -57,18 +60,18 @@ rustPlatform.buildRustPackage (
     __structuredAttrs = true;
 
     pname = "wealthfolio-server";
-    version = "3.11.0";
+    version = "3.12.0";
 
     src = fetchFromGitHub {
       owner = "wealthfolio";
       repo = "wealthfolio";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-1caBvxUE4JRcRyHwyxfxVITF7QMWjWnnoIkkBXfUh0g=";
+      hash = "sha256-Z89ZF/BTa6fU/Ogi5V4KhDDlcHKQHIOhUv5if9QrPB8=";
     };
 
     cargoRoot = ".";
     buildAndTestSubdir = "apps/server";
-    cargoHash = "sha256-zim5nmTBsxvZqU7iobPf5orM0MAJLoXq5rvNgeM8+LE=";
+    cargoHash = "sha256-IoKuEkgVju7+f6kFvtQPU9dAulBk4bjtfcN3jmdm384=";
 
     env = {
       OPENSSL_NO_VENDOR = 1;
@@ -80,7 +83,12 @@ rustPlatform.buildRustPackage (
       pkg-config
     ];
 
-    buildInputs = [ openssl ];
+    buildInputs = [
+      openssl
+      aws-lc
+      sqlcipher
+      zstd
+    ];
 
     postPatch = ''
       # The configuration tests intentionally wipe the environment to simulate a blank slate.
