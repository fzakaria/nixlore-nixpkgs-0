From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtk: 0.50.0 -> 1.0.1
Date: Sun, 18 Oct 2026 09:52:28 +0000
Message-ID: <575549.patch.e529d68ad3bc@nixpkgs.nixlore.dev>
In-Reply-To: <575549@nixpkgs.nixlore.dev>
References: <575549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575549/commits/e529d68ad3bc55e89133aec9942d44034223a920
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rtk-ai/rtk/compare/v0.50.0...v1.0.1

Changelog: https://github.com/rtk-ai/rtk/blob/v1.0.1/CHANGELOG.md

Assisted-by: Crush (gemini-4-argon)
---
 pkgs/by-name/rt/rtk/package.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
index 23e41ecc3f7d..1d28d4f71d90 100644
--- a/pkgs/by-name/rt/rtk/package.nix
+++ b/pkgs/by-name/rt/rtk/package.nix
@@ -6,6 +6,9 @@
   pkg-config,
   sqlite,
   gitMinimal,
+  curl,
+  jq,
+  coreutils,
   writableTmpDirAsHomeHook,
   versionCheckHook,
   nix-update-script,
@@ -13,17 +16,25 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rtk";
-  version = "0.50.0";
+  version = "1.0.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rtk-ai";
     repo = "rtk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cQq+iJ6L7YTc9oinNw1X+qt8PkDhYM/mi7tXMJf7fp8=";
+    hash = "sha256-8nf2q6SGupoOqaf97TdD37lSCj7cMNfYGwX+42mWz1k=";
   };
 
-  cargoHash = "sha256-COpR8TZJgim/WxRG//bEKc4tAEWy0GfkGcFK/dnpRlQ=";
+  cargoHash = "sha256-WoBuQ+Meml4wXSp8bQTckjvjriKsSOs0vSijWo0frq8=";
+
+  postPatch = ''
+    substituteInPlace tests/run_shell_test.rs \
+      --replace-fail /usr/bin/printf ${lib.getExe' coreutils "printf"} \
+      --replace-fail /bin/echo ${lib.getExe' coreutils "echo"} \
+      --replace-fail /bin/true ${lib.getExe' coreutils "true"} \
+      --replace-fail /bin/false ${lib.getExe' coreutils "false"}
+  '';
 
   nativeBuildInputs = [
     makeWrapper
@@ -45,7 +56,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeCheckInputs = [
+    curl
     gitMinimal
+    jq
     writableTmpDirAsHomeHook
   ];
 
@@ -55,6 +68,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=signalled_run_still_prints_captured_output"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
@@ -72,7 +87,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "CLI proxy that reduces LLM token consumption by 60-90% on common dev commands";
     homepage = "https://github.com/rtk-ai/rtk";
     changelog = "https://github.com/rtk-ai/rtk/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = lib.licenses.asl20;
+    license = with lib.licenses; [
+      asl20
+      bsl11
+    ];
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "rtk";
   };
