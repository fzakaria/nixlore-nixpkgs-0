From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mjolnir: run tests
Date: Thu, 29 Oct 2026 18:21:16 +0000
Message-ID: <580627.patch.f2762faf88bf@nixpkgs.nixlore.dev>
In-Reply-To: <580627@nixpkgs.nixlore.dev>
References: <580627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580627/commits/f2762faf88bfbdc484f80a70dcc0afbd64d33e27
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mj/mjolnir/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/mj/mjolnir/package.nix b/pkgs/by-name/mj/mjolnir/package.nix
index cf25f0e8af5c..9e4de8b12a22 100644
--- a/pkgs/by-name/mj/mjolnir/package.nix
+++ b/pkgs/by-name/mj/mjolnir/package.nix
@@ -41,9 +41,24 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
+  preBuild = ''
+    ln -s ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs/*.node \
+      node_modules/@matrix-org/matrix-sdk-crypto-nodejs/
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    yarn --offline test
+
+    runHook postCheck
+  '';
+
   postInstall = ''
     cp -r lib/* $out/lib/node_modules/mjolnir/lib/
 
+    # Sadly, not automatically installed
     rm -rf $out/lib/node_modules/mjolnir/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
     ln -s ${matrix-sdk-crypto-nodejs}/lib/node_modules/@matrix-org/matrix-sdk-crypto-nodejs $out/lib/node_modules/mjolnir/node_modules/@matrix-org/matrix-sdk-crypto-nodejs
 
