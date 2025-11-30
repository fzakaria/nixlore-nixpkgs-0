From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] masklint: 0.3.0 -> 0.4.1
Date: Sun, 30 Nov 2025 03:08:49 +0000
Message-ID: <466465.patch.89607b14e93f@nixpkgs.nixlore.dev>
In-Reply-To: <466465@nixpkgs.nixlore.dev>
References: <466465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466465/commits/89607b14e93fe675ee75fa62f35692925c51b58d
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes masklint#6
---
 pkgs/by-name/ma/masklint/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/masklint/package.nix b/pkgs/by-name/ma/masklint/package.nix
index 431b43d34200..e865d017eb14 100644
--- a/pkgs/by-name/ma/masklint/package.nix
+++ b/pkgs/by-name/ma/masklint/package.nix
@@ -2,11 +2,14 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  shellcheck,
+  ruff,
+  rubocop,
   nix-update-script,
 }:
 
 let
-  version = "0.3.0";
+  version = "0.4.1";
 in
 rustPlatform.buildRustPackage {
   pname = "masklint";
@@ -16,10 +19,16 @@ rustPlatform.buildRustPackage {
     owner = "brumhard";
     repo = "masklint";
     rev = "v${version}";
-    hash = "sha256-Dku2pDUCblopHtoj6viUqHVpVH5GDApp+QLjor38j7g=";
+    hash = "sha256-PhhSJwzLTMFmisrdmsRjxWDBkBr+NjIkENHjdkTeviM=";
   };
 
-  cargoHash = "sha256-TDk7hEZ628iUnKI0LMBtsSAVNF6BGukHwB8kh70eo4U=";
+  cargoHash = "sha256-WZwl7fdy1HNKQU1zCwifoOvmFRr/fnsvmIG2wf6ILPY=";
+
+  nativeCheckInputs = [
+    shellcheck # shells
+    ruff # python
+    rubocop # ruby
+  ];
 
   passthru.updateScript = nix-update-script { };
 
