From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/37] php.extensions.zstd: use `finalAttrs` pattern
Date: Thu, 19 Nov 2026 17:43:56 +0000
Message-ID: <590531.patch.a6608c46d023@nixpkgs.nixlore.dev>
In-Reply-To: <590531@nixpkgs.nixlore.dev>
References: <590531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590531/commits/a6608c46d023584abfe9e64dfe986ac66ec80fe7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/zstd/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/php-packages/zstd/default.nix b/pkgs/development/php-packages/zstd/default.nix
index 9979577f89a2..4c35c19cb52a 100644
--- a/pkgs/development/php-packages/zstd/default.nix
+++ b/pkgs/development/php-packages/zstd/default.nix
@@ -6,17 +6,14 @@
   fetchFromGitHub,
 }:
 
-let
-  version = "0.18.0";
-in
-buildPecl {
-  inherit version;
+buildPecl (finalAttrs: {
   pname = "zstd";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "kjdev";
     repo = "php-ext-zstd";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-3uTuAfHSeLKMbaRkUMUo3WWA4oGT7nXqXWlB1DUfzao=";
   };
 
@@ -32,4 +29,4 @@ buildPecl {
     homepage = "https://github.com/kjdev/php-ext-zstd";
     maintainers = [ ];
   };
-}
+})
