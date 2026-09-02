From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] reticulum-go: 0.9.6 -> 1.0.1
Date: Wed, 02 Sep 2026 23:15:36 +0000
Message-ID: <559318.patch.01d124428bbf@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/01d124428bbfb52c019328fc7dd68a6b052b4246
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Injected the version via ldflags and added `versionCheckHook`
---
 pkgs/by-name/re/reticulum-go/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index 3a70dd00225f..3219af90631d 100644
--- a/pkgs/by-name/re/reticulum-go/package.nix
+++ b/pkgs/by-name/re/reticulum-go/package.nix
@@ -3,11 +3,12 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "reticulum-go";
-  version = "0.9.6";
+  version = "1.0.1";
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -15,15 +16,9 @@ buildGoModule (finalAttrs: {
     owner = "Quad4-Software";
     repo = "Reticulum-Go";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rji6MJQAN48zKsLHQS8ukbi9pWjHPEbezXJu/700HZs=";
+    hash = "sha256-QPf8MymZUW8DbYYgE1hGqKNQJNunyigJMgh/tYJaW1k=";
   };
 
-  # TODO: Remove this when https://github.com/NixOS/nixpkgs/pull/527289 has landed in `master`
-  postPatch = ''
-    substituteInPlace go.mod \
-      --replace-fail "1.26.4" "1.26.3"
-  '';
-
   vendorHash = null;
 
   subPackages = [ "cmd/reticulum-go" ];
@@ -31,11 +26,15 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
+    "-X main.defaultVersion=${finalAttrs.version}"
   ];
 
   # Required for some tests on darwin.
   __darwinAllowLocalNetworking = true;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
