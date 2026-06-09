From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] taler-wallet-core: update pnpm & fetcher versions
Date: Tue, 09 Jun 2026 18:44:05 +0000
Message-ID: <530015.c4662941144@nixpkgs.nixlore.dev>
In-Reply-To: <530015@nixpkgs.nixlore.dev>
References: <530015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530015#issuecomment-4662941144
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix here would be to wait for https://github.com/NixOS/nixpkgs/pull/514575 and #528786 to be backported.

But I think you should revert the nodejs-slim changes picked from master for this PR as #514575 wasn't backported.

```diff
diff --git a/pkgs/by-name/ta/taler-wallet-core/package.nix b/pkgs/by-name/ta/taler-wallet-core/package.nix
index 5570e1bd369b..a50d2cb354b1 100644
--- a/pkgs/by-name/ta/taler-wallet-core/package.nix
+++ b/pkgs/by-name/ta/taler-wallet-core/package.nix
@@ -7,7 +7,7 @@
   fetchgit,
   srcOnly,
   removeReferencesTo,
-  nodejs-slim_24,
+  nodejs_24,
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -17,10 +17,8 @@
   zip,
 }:
 let
-  nodeSources = (srcOnly nodejs-slim_24).overrideAttrs {
-    outputChecks = { };
-  };
-  pnpm' = pnpm_11.override { nodejs = nodejs-slim_24; };
+  nodeSources = srcOnly nodejs_24;
+  pnpm' = pnpm_11.override { nodejs = nodejs_24; };
   esbuild' = esbuild.override {
     buildGoModule =
       args:
@@ -63,8 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     customPython
-    nodejs-slim_24
-    nodejs-slim_24.npm
+    nodejs_24
     pnpmConfigHook
     pnpm'
     gitMinimal
@@ -73,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    nodejs-slim_24
+    nodejs_24
   ];
 
   # Make a fake git repo with a commit.
```
