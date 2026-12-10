From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apko: add updateScript
Date: Thu, 10 Dec 2026 20:56:55 +0000
Message-ID: <600493.patch.10627ad7f436@nixpkgs.nixlore.dev>
In-Reply-To: <600493@nixpkgs.nixlore.dev>
References: <600493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600493/commits/10627ad7f4368dbb0d5c161ae32fa7584de480cc
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ap/apko/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index 39dea30d824f..19aceca0fe90 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -7,6 +7,7 @@
   installShellFiles,
   versionCheckHook,
   buildPackages,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -112,6 +113,8 @@ buildGoModule (finalAttrs: {
   doInstallCheck = true;
   versionCheckProgramArg = "version";
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     homepage = "https://apko.dev/";
     changelog = "https://github.com/chainguard-dev/apko/releases/tag/v${finalAttrs.version}";
