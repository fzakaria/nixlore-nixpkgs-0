From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gh: enable tests
Date: Wed, 21 Oct 2026 02:02:02 +0000
Message-ID: <576643.patch.79f0b24ec320@nixpkgs.nixlore.dev>
In-Reply-To: <576643@nixpkgs.nixlore.dev>
References: <576643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576643/commits/79f0b24ec3208dc95b4a4599b980d3958157db1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 36310529405002d31fc7ba52a63f2837a3d65586)
---
 pkgs/by-name/gh/gh/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/gh/package.nix b/pkgs/by-name/gh/gh/package.nix
index cba9d07751cb..078d2c436f6e 100644
--- a/pkgs/by-name/gh/gh/package.nix
+++ b/pkgs/by-name/gh/gh/package.nix
@@ -6,6 +6,10 @@
   stdenv,
   versionCheckHook,
   makeWrapper,
+
+  writableTmpDirAsHomeHook,
+  git,
+  openssh,
 }:
 
 buildGo127Module (finalAttrs: {
@@ -69,8 +73,18 @@ buildGo127Module (finalAttrs: {
     runHook postInstall
   '';
 
-  # most tests require network access
-  doCheck = false;
+  nativeCheckInputs = [
+    openssh
+    git
+    writableTmpDirAsHomeHook
+  ];
+  doCheck = true;
+  __darwinAllowLocalNetworking = finalAttrs.finalPackage.doCheck;
+  checkPhase = ''
+    runHook preCheck
+    go test ./...
+    runHook postCheck
+  '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
