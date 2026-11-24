From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ant: add versionCheckHook
Date: Tue, 24 Nov 2026 10:16:23 +0000
Message-ID: <592514.patch.49d6db972db6@nixpkgs.nixlore.dev>
In-Reply-To: <592514@nixpkgs.nixlore.dev>
References: <592514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592514/commits/49d6db972db6af4f8e5336d88fe6ca3be1537619
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This required to make the binary hermetic by adding
missing runtime dependencies that are typically present.
---
 pkgs/by-name/an/ant/package.nix | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/ant/package.nix b/pkgs/by-name/an/ant/package.nix
index 5e8f625ca127..98fa7c1f9274 100644
--- a/pkgs/by-name/an/ant/package.nix
+++ b/pkgs/by-name/an/ant/package.nix
@@ -4,7 +4,10 @@
   stdenv,
   jdk,
   makeWrapper,
+  coreutils,
+  gnused,
   gitUpdater,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,10 +39,23 @@ stdenv.mkDerivation (finalAttrs: {
     # upstream dist/bin/ant honours JAVA_HOME, then falls back to `java`
     # on PATH — so add our JDK as a *fallback*, user's JDK still wins
     makeWrapper $out/share/ant/bin/ant $out/bin/ant \
-      --suffix PATH : ${lib.makeBinPath [ jdk ]}
+      --set-default JAVA_HOME ${jdk.home} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          jdk
+          coreutils
+          gnused
+        ]
+      }
     runHook postInstall
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "-version";
+
   passthru = {
     home = "${finalAttrs.finalPackage}/share/ant";
     updateScript = gitUpdater {
