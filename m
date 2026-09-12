From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] samloader-rs: 2.0.0 -> 2.1.0
Date: Sat, 12 Sep 2026 10:04:33 +0000
Message-ID: <562544.patch.b412f98b6603@nixpkgs.nixlore.dev>
In-Reply-To: <562544@nixpkgs.nixlore.dev>
References: <562544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562544/commits/b412f98b660380b5d8730f35fc070c251a3419d3
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/sa/samloader-rs/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/samloader-rs/package.nix b/pkgs/by-name/sa/samloader-rs/package.nix
index 4ba5cad133e6..0369081660e7 100644
--- a/pkgs/by-name/sa/samloader-rs/package.nix
+++ b/pkgs/by-name/sa/samloader-rs/package.nix
@@ -7,19 +7,21 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "samloader-rs";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "topjohnwu";
     repo = "samloader-rs";
     tag = finalAttrs.version;
-    hash = "sha256-vUoRO//RSPv0Z69nyeiwtFIN+5lkOjguR96KjsLpc5U=";
+    hash = "sha256-ObqatL1cu45KWQ3nL7lgxHjOpXSVQm6uqjyqSkZWMaA=";
   };
 
-  cargoHash = "sha256-rqJ0/h/HDBlXQ7MGQspKXMSUEGaddkxRqdQmwSlfttc=";
+  cargoHash = "sha256-FOoL3D0IaZ+MQKLHv1v0g/FkZQeG5GgR4D7K/Xbx9wU=";
 
   nativeBuildInputs = [ perl ];
 
+  checkFeatures = [ "mock" ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
