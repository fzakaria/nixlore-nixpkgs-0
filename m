From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] llama-swap: 165 -> 172
Date: Sun, 30 Nov 2025 17:04:59 +0000
Message-ID: <466620.patch.62159d24b888@nixpkgs.nixlore.dev>
In-Reply-To: <466620@nixpkgs.nixlore.dev>
References: <466620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466620/commits/62159d24b888b121762ee466fc01e499a7d55e85
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mostlygeek/llama-swap/compare/v165...v170

Changelog: https://github.com/mostlygeek/llama-swap/releases/tag/v172
---
 pkgs/by-name/ll/llama-swap/package.nix | 21 +++++++++++++++++----
 pkgs/by-name/ll/llama-swap/ui.nix      |  3 ++-
 2 files changed, 19 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index 18f8c1ea75dd..27feb8d88b3b 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -9,6 +9,7 @@
   callPackage,
 
   nixosTests,
+  nix-update-script,
 }:
 
 let
@@ -16,13 +17,18 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "llama-swap";
-  version = "165";
+  version = "172";
+
+  outputs = [
+    "out"
+    "wol" # wake on lan proxy
+  ];
 
   src = fetchFromGitHub {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3NlA4LnAJ1qCy1+Jcv6wrPg/7trQhpwx00Sk98V7ZdY=";
+    hash = "sha256-4yTcYYwFA+fDw9spzZhvAXETkmrmD5kMoe4d/fvk8D0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -38,7 +44,6 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-5mmciFAGe8ZEIQvXejhYN+ocJL3wOVwevIieDuokhGU=";
 
   passthru.ui = callPackage ./ui.nix { llama-swap = finalAttrs.finalPackage; };
-  passthru.npmDepsHash = "sha256-F6izMZY4554M6PqPYjKcjNol3A6BZHHYA0CIcNrU5JA=";
 
   nativeBuildInputs = [
     versionCheckHook
@@ -108,14 +113,22 @@ buildGoModule (finalAttrs: {
     rm "$GOPATH/bin/simple-responder"
   '';
 
-  preInstall = ''
+  postInstall = ''
     install -Dm444 -t "$out/share/llama-swap" config.example.yaml
+    mkdir -p "$wol/bin"
+    mv "$out/bin/wol-proxy" "$wol/bin/"
   '';
 
   doInstallCheck = true;
   versionCheckProgramArg = "-version";
 
   passthru.tests.nixos = nixosTests.llama-swap;
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--subpackage"
+      "ui"
+    ];
+  };
 
   meta = {
     homepage = "https://github.com/mostlygeek/llama-swap";
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index a54cf1382739..1065316d6007 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -6,7 +6,8 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "${llama-swap.pname}-ui";
-  inherit (llama-swap) version src npmDepsHash;
+  inherit (llama-swap) version src;
+  npmDepsHash = "sha256-uxZn/VYrGHcDfNiudDPrV6dR7Z/ZDTj0MetpB/hoGWQ=";
 
   postPatch = ''
     substituteInPlace vite.config.ts \
