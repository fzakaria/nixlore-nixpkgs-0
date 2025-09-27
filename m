From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gemini-cli-bin: add installCheckPhase
Date: Sat, 27 Sep 2025 10:20:15 +0000
Message-ID: <446606.patch.5dc74ce5692a@nixpkgs.nixlore.dev>
In-Reply-To: <446606@nixpkgs.nixlore.dev>
References: <446606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446606/commits/5dc74ce5692a0256d4f2b08bcbbb66b5b0300c1d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original check on `gemini mcp list` output was simplified
as suggested by the co-author to check the `gemini -v` exit code instead.

Co-authored-by: ljxfstorm <ljxf.storm@live.cn>
---
 pkgs/by-name/ge/gemini-cli-bin/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ge/gemini-cli-bin/package.nix b/pkgs/by-name/ge/gemini-cli-bin/package.nix
index 272b96432518..f31770f73130 100644
--- a/pkgs/by-name/ge/gemini-cli-bin/package.nix
+++ b/pkgs/by-name/ge/gemini-cli-bin/package.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   nodejs,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -17,6 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   phases = [
     "installPhase"
     "fixupPhase"
+    "installCheckPhase"
   ];
 
   strictDeps = true;
@@ -31,6 +33,19 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    writableTmpDirAsHomeHook
+  ];
+  # versionCheckHook cannot be used because the reported version might be incorrect (e.g., 0.6.1 returns 0.6.0).
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "$out/bin/gemini" -v
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = nix-update-script {
     # Ignore `preview` and `nightly` tags
     extraArgs = [ "--version-regex=^v([0-9.]+)$" ];
