From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pay-respects: install man pages
Date: Tue, 06 Oct 2026 05:18:17 +0000
Message-ID: <570765.patch.072b496832f1@nixpkgs.nixlore.dev>
In-Reply-To: <570765@nixpkgs.nixlore.dev>
References: <570765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570765/commits/072b496832f16d1fc09b2f7ea11207fc3b525913
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/pa/pay-respects/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pa/pay-respects/package.nix b/pkgs/by-name/pa/pay-respects/package.nix
index 358bf3ed96fe..71749bfd6e86 100644
--- a/pkgs/by-name/pa/pay-respects/package.nix
+++ b/pkgs/by-name/pa/pay-respects/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromCodeberg,
+  installShellFiles,
   rustPlatform,
   versionCheckHook,
   withRuntimeRules ? true,
@@ -36,6 +37,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optional withRuntimeRules "-p pay-respects-module-runtime-rules"
   ++ lib.optional withRequestAi "-p pay-respects-module-request-ai";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage man/*
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
