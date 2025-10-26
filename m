From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avalanchego: 1.13.2 -> 1.14.0; avoid pre-releases in updateScript
Date: Sun, 26 Oct 2025 21:18:37 +0000
Message-ID: <456007.patch.7e58498e4a91@nixpkgs.nixlore.dev>
In-Reply-To: <456007@nixpkgs.nixlore.dev>
References: <456007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456007/commits/7e58498e4a915b24e37bc4fff655ca9c9610e601
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ava-labs/avalanchego/compare/v1.13.2...v1.14.0

Changelogs:
* https://github.com/ava-labs/avalanchego/releases/tag/v1.13.3
* https://github.com/ava-labs/avalanchego/releases/tag/v1.13.4
* https://github.com/ava-labs/avalanchego/releases/tag/v1.13.5
* https://github.com/ava-labs/avalanchego/releases/tag/v1.14.0
---
 pkgs/by-name/av/avalanchego/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/av/avalanchego/package.nix b/pkgs/by-name/av/avalanchego/package.nix
index 4bb85ddcbb7c..816c699153b8 100644
--- a/pkgs/by-name/av/avalanchego/package.nix
+++ b/pkgs/by-name/av/avalanchego/package.nix
@@ -7,19 +7,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "avalanchego";
-  version = "1.13.2";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "ava-labs";
     repo = "avalanchego";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XGRGjoZyhvcQFhfZIYdljT77SUxrWhD46F6ckxD602Q=";
+    hash = "sha256-jMMnhzrNoorU/GtDKXFnS7bbEc052qAMkFgWWwzlBwg=";
   };
 
   # https://github.com/golang/go/issues/57529
   proxyVendor = true;
 
-  vendorHash = "sha256-mff3Hlkp6gfq8HS7ypz9QikbDo98SwHF3g3Bq3i9RMY=";
+  vendorHash = "sha256-CnbXcDOXk/RuGqtIGdWqsJBaQdIIzTLz2hmxR29Gt0Y=";
 
   subPackages = [ "main" ];
 
@@ -33,7 +33,10 @@ buildGoModule (finalAttrs: {
     mv $out/bin/{main,avalanchego}
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    # Needed to avoid pre-releases
+    extraArgs = [ "--use-github-releases" ];
+  };
 
   meta = {
     description = "Go implementation of an Avalanche node";
