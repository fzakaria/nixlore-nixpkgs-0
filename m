From: "Chris Portela" <chris@chrisportela.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openclaw: 2026.10.5 -> 2026.11.3
Date: Thu, 12 Nov 2026 21:02:13 +0000
Message-ID: <587370.patch.5196c9249416@nixpkgs.nixlore.dev>
In-Reply-To: <587370@nixpkgs.nixlore.dev>
References: <587370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587370/commits/5196c9249416052b7bbb65c0791ddbd7fff120ce
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclaw/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 874d79d79cb0..fc8f4213df9d 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -11,7 +11,7 @@
   versionCheckHook,
   rolldown,
   installShellFiles,
-  version ? "2026.10.5",
+  version ? "2026.11.3",
 }:
 let
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_24; };
@@ -24,10 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+Bqk2u4hDiyqK1upJ96tc6Zu5dDNjIl/yhKtMB1XUZw=";
+    hash = "sha256-wBHvOpO6Si9ZkymTI5VCSJrMMnJgjpyXrMY7MATP+Js=";
   };
 
-  pnpmDepsHash = "sha256-wOuGt0xrVC5MUJ2xn4erfkkl20TsMqIsjuLAMOSMAes=";
+  pnpmDepsHash = "sha256-6DadDokhfKoMo/xqkXO7NHvOuVdeiJSQPfOpOcHEzMY=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
@@ -90,6 +90,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       $libdir/node_modules/.pnpm/node_modules/moltbot \
       $libdir/node_modules/.pnpm/node_modules/openclaw-control-ui \
       $libdir/node_modules/.pnpm/node_modules/@openclaw/example-ai-chat
+      $libdir/node_modules/.pnpm/node_modules/@openclaw/solid-lint
 
     # Remove broken symlinks created by pnpm workspace linking in extensions
     find $libdir/extensions $libdir/packages -xtype l -delete
