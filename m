From: "Soner Sayakci" <github@shyim.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] shopware-cli: 0.17.0 -> 0.19.5
Date: Fri, 23 Oct 2026 09:49:25 +0000
Message-ID: <577736.patch.a2ab117a9d37@nixpkgs.nixlore.dev>
In-Reply-To: <577736@nixpkgs.nixlore.dev>
References: <577736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577736/commits/a2ab117a9d3734a6f5f07fa2e70bc01578c044d5
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shopware/shopware-cli/releases/tag/0.19.5

Use buildGo127Module because upstream requires Go 1.27.

Built and tested on aarch64-linux, including the upstream test suite and shopware-cli --version.

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/sh/shopware-cli/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shopware-cli/package.nix b/pkgs/by-name/sh/shopware-cli/package.nix
index ec23619793d1..9a430ed5151d 100644
--- a/pkgs/by-name/sh/shopware-cli/package.nix
+++ b/pkgs/by-name/sh/shopware-cli/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   makeWrapper,
@@ -9,14 +9,14 @@
   git,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "shopware-cli";
-  version = "0.17.0";
+  version = "0.19.5";
   src = fetchFromGitHub {
     repo = "shopware-cli";
     owner = "shopware";
     tag = finalAttrs.version;
-    hash = "sha256-VEpQUHEmShrTu+SCZh32X8f2vq7irv+lUOrZ9jZpY8c=";
+    hash = "sha256-fvvGojs+NZdtz56LnIadtvQiUo8meQ72o7jytS/bnJ4=";
   };
 
   nativeBuildInputs = [
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     dart-sass
   ];
 
-  vendorHash = "sha256-Nsvoqp+Wvf2ZCwb8C+TavpBsVrMTlGwR19fjks0Y2Gs=";
+  vendorHash = "sha256-quTZYiVyFtK0esZ2GryF9XbOXTUJ0xRXUyTM3EtFehw=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd shopware-cli \
