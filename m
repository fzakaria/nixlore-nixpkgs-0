From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] candle: fix build on darwin
Date: Fri, 18 Sep 2026 10:54:33 +0000
Message-ID: <564550.patch.edc13a245095@nixpkgs.nixlore.dev>
In-Reply-To: <564550@nixpkgs.nixlore.dev>
References: <564550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564550/commits/edc13a245095ce8b0ecc76e8a6c1df1a9902069c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/candle/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ca/candle/package.nix b/pkgs/by-name/ca/candle/package.nix
index 7e7f4a9a1862..080547b72631 100644
--- a/pkgs/by-name/ca/candle/package.nix
+++ b/pkgs/by-name/ca/candle/package.nix
@@ -37,11 +37,20 @@ stdenv.mkDerivation (finalAttrs: {
     qt5.qtserialport
   ];
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm755 Candle $out/bin/candle
-    runHook postInstall
-  '';
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+        mkdir -p $out/Applications
+        cp -r Candle.app $out/Applications/
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+        install -Dm755 Candle $out/bin/candle
+        runHook postInstall
+      '';
 
   doInstallCheck = true;
 
