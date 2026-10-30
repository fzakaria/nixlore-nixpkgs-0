From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kustomize: 5.8.2 -> 5.8.3
Date: Fri, 30 Oct 2026 18:38:16 +0000
Message-ID: <581074.patch.7b10653d04a3@nixpkgs.nixlore.dev>
In-Reply-To: <581074@nixpkgs.nixlore.dev>
References: <581074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581074/commits/7b10653d04a3ea2a07ea798876805f41a4d03ecb
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.8.3 requires go >= 1.27.0 in go.mod, so build with buildGo127Module.

Changelog: https://github.com/kubernetes-sigs/kustomize/releases/tag/kustomize/v5.8.3

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ku/kustomize/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ku/kustomize/package.nix b/pkgs/by-name/ku/kustomize/package.nix
index a5a7b77c482a..1dd9d3afbb77 100644
--- a/pkgs/by-name/ku/kustomize/package.nix
+++ b/pkgs/by-name/ku/kustomize/package.nix
@@ -1,16 +1,16 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   kustomize,
   testers,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "kustomize";
-  version = "5.8.2";
+  version = "5.8.3";
 
   ldflags =
     let
@@ -26,13 +26,13 @@ buildGoModule (finalAttrs: {
     owner = "kubernetes-sigs";
     repo = "kustomize";
     rev = "kustomize/v${finalAttrs.version}";
-    hash = "sha256-5+vLnlzGLsiyw221qltrGL562AKeCO8iA9Z7aNyzkCs=";
+    hash = "sha256-eSb1XL8qdSfOKU3IO4epstT/Q1c5X9YQMbJFyd/3xzI=";
   };
 
   # avoid finding test and development commands
   modRoot = "kustomize";
   proxyVendor = true;
-  vendorHash = "sha256-EFNdc2f47Yga9/BSkSE/AraB05mTRgjtwPQ0iP2Nzzs=";
+  vendorHash = "sha256-NkW0o++io+RevB7G3mjmtRzF98J5E4Bc3ftlUIEZiH0=";
 
   nativeBuildInputs = [ installShellFiles ];
 
