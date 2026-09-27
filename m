From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] gh: enable tests
Date: Sun, 27 Sep 2026 11:33:08 +0000
Message-ID: <567443.patch.363105294050@nixpkgs.nixlore.dev>
In-Reply-To: <567443@nixpkgs.nixlore.dev>
References: <567443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567443/commits/36310529405002d31fc7ba52a63f2837a3d65586
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
