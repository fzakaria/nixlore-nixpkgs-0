From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samloader-rs: fix build
Date: Tue, 10 Nov 2026 12:25:52 +0000
Message-ID: <586065.patch.26521b335ef8@nixpkgs.nixlore.dev>
In-Reply-To: <586065@nixpkgs.nixlore.dev>
References: <586065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586065/commits/26521b335ef8313d1d1a3e460ad4d79514ff613c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/sa/samloader-rs/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samloader-rs/package.nix b/pkgs/by-name/sa/samloader-rs/package.nix
index dff7ad9fcee1..db2e85f5dc39 100644
--- a/pkgs/by-name/sa/samloader-rs/package.nix
+++ b/pkgs/by-name/sa/samloader-rs/package.nix
@@ -2,7 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   perl,
+  pkg-config,
   cacert,
   nix-update-script,
 }:
@@ -19,10 +21,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-L3Ysb26pp2HXxIwj58TFBQtWp4K8gzi6C7HMrGjFyIE=";
 
-  nativeBuildInputs = [ perl ];
+  nativeBuildInputs = [
+    perl
+    pkg-config
+  ];
 
   nativeCheckInputs = [ cacert ];
 
+  buildInputs = [ aws-lc ];
+
   checkFeatures = [ "mock" ];
 
   passthru.updateScript = nix-update-script { };
