From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] tantivy-go: use finalAttrs
Date: Mon, 08 Sep 2025 02:30:36 +0000
Message-ID: <441095.patch.f2de20805aac@nixpkgs.nixlore.dev>
In-Reply-To: <441095@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095/commits/f2de20805aac97659865253acbad6e621d5ea7a6
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tantivy-go/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/tantivy-go/package.nix b/pkgs/by-name/ta/tantivy-go/package.nix
index 9de1f1a9ee12..9cc986c87a6f 100644
--- a/pkgs/by-name/ta/tantivy-go/package.nix
+++ b/pkgs/by-name/ta/tantivy-go/package.nix
@@ -4,14 +4,14 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tantivy-go";
   version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "anyproto";
     repo = "tantivy-go";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ksHw+62JwQrzxLuXwYfTLOkC22Miz1Rpl5XX8+vPBcM=";
   };
 
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   cargoRoot = "rust";
-  buildAndTestSubdir = cargoRoot;
+  buildAndTestSubdir = finalAttrs.cargoRoot;
 
   meta = {
     description = "Tantivy go bindings";
@@ -34,4 +34,4 @@ rustPlatform.buildRustPackage rec {
       kira-bruneau
     ];
   };
-}
+})
