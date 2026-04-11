From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] nhost-cli: 1.31.3 -> 1.42.1
Date: Sat, 11 Apr 2026 09:40:36 +0000
Message-ID: <508917.patch.48b62dcc9918@nixpkgs.nixlore.dev>
In-Reply-To: <508917@nixpkgs.nixlore.dev>
References: <508917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508917/commits/48b62dcc9918de14e89400e266658c903eae8e05
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90f0af71f27f3baa60054a1a4e23782754dffb9d)
---
 pkgs/by-name/nh/nhost-cli/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/nh/nhost-cli/package.nix b/pkgs/by-name/nh/nhost-cli/package.nix
index 81c51a2a3191..d33d05c22b97 100644
--- a/pkgs/by-name/nh/nhost-cli/package.nix
+++ b/pkgs/by-name/nh/nhost-cli/package.nix
@@ -1,26 +1,28 @@
 {
   lib,
-  buildGoModule,
+  buildGo126Module,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGo126Module (finalAttrs: {
   pname = "nhost-cli";
-  version = "1.31.3";
+  version = "1.42.1";
 
   src = fetchFromGitHub {
     owner = "nhost";
-    repo = "cli";
-    tag = "v${version}";
-    hash = "sha256-hUltJCehmlIDRLdJNGC/Oyjl6rnQHzjxSjrQEaDCdAo=";
+    repo = "nhost";
+    tag = "cli@${finalAttrs.version}";
+    hash = "sha256-n61YgU1/Ad1NMZr/1/jnmuZpN8PemPUW/gomf+ETvRw=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/cli";
+
   vendorHash = null;
 
   ldflags = [
     "-s"
-    "-w"
-    "-X=main.Version=v${version}"
+    "-X=main.Version=v${finalAttrs.version}"
   ];
 
   postInstall = ''
@@ -30,12 +32,15 @@ buildGoModule rec {
   # require network access
   checkFlags = [ "-skip=^TestMakeJSONRequest$" ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Tool for setting up a local development environment for Nhost";
     homepage = "https://github.com/nhost/cli";
-    changelog = "https://github.com/nhost/cli/releases/tag/v${version}";
+    changelog = "https://github.com/nhost/nhost/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "nhost";
   };
-}
+})
