From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] artalk: fix generation of shell completion
Date: Thu, 29 Oct 2026 23:59:22 +0000
Message-ID: <580732.patch.89c4507d78ad@nixpkgs.nixlore.dev>
In-Reply-To: <580732@nixpkgs.nixlore.dev>
References: <580732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580732/commits/89c4507d78ad79cbf2754c9bdf974db1832c4057
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index e9002751d97a..869b5af999be 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -7,6 +7,7 @@
   stdenv,
   nixosTests,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
@@ -33,7 +34,10 @@ buildGoModule (finalAttrs: {
 
   env.CGO_ENABLED = 0;
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    writableTmpDirAsHomeHook
+  ];
 
   # TestAuthSSOExchange
   __darwinAllowLocalNetworking = true;
