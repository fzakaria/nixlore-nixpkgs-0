From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eask-cli: use GitHub releases for update script
Date: Sun, 08 Mar 2026 21:27:46 +0000
Message-ID: <498036.patch.f5cf16062266@nixpkgs.nixlore.dev>
In-Reply-To: <498036@nixpkgs.nixlore.dev>
References: <498036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498036/commits/f5cf1606226673f5a5a9fa521ad7645199361dd5
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use --use-github-releases to avoid triggering updates on pre-releases.
---
 pkgs/by-name/ea/eask-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ea/eask-cli/package.nix b/pkgs/by-name/ea/eask-cli/package.nix
index 0d81e23ef65d..0afd665f83f1 100644
--- a/pkgs/by-name/ea/eask-cli/package.nix
+++ b/pkgs/by-name/ea/eask-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -26,6 +27,10 @@ buildNpmPackage (finalAttrs: {
 
   doInstallCheck = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
   meta = {
     changelog = "https://github.com/emacs-eask/cli/blob/${finalAttrs.version}/CHANGELOG.md";
     description = "CLI for building, runing, testing, and managing your Emacs Lisp dependencies";
