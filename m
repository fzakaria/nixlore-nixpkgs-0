From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemini-cli: 0.1.14 -> 0.1.18
Date: Fri, 08 Aug 2025 15:37:59 +0000
Message-ID: <432020.c3168335954@nixpkgs.nixlore.dev>
In-Reply-To: <432020@nixpkgs.nixlore.dev>
References: <432020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432020#issuecomment-3168335954
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the diff to apply to fix your stuff:

```diff
diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
index 1ef5281b6d..eec950fc3f 100644
--- a/pkgs/by-name/ge/gemini-cli/package.nix
+++ b/pkgs/by-name/ge/gemini-cli/package.nix
@@ -1,30 +1,31 @@
 {
   lib,
-  stdenvNoCC,
   buildNpmPackage,
   fetchFromGitHub,
   fetchNpmDeps,
   gitUpdater,
 }:
 
-let
-  upstreamSrc = fetchFromGitHub {
-    owner = "google-gemini";
-    repo = "gemini-cli";
-    tag = "v0.1.17";
-    hash = "sha256-4PnyJKAiRksiGac6/ibZ/DhFhCFsFn+hjEPqml2XVfk=";
-  };
-in
-
 buildNpmPackage (finalAttrs: {
   pname = "gemini-cli";
   version = "0.1.17";
 
-  src = upstreamSrc;
+  src = fetchFromGitHub {
+    owner = "google-gemini";
+    repo = "gemini-cli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EzzHMtT4sIKTjxC2BR13wTVHsozCsv4/fLeMaSIUBuM=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
+  };
 
   npmDeps = fetchNpmDeps {
-    src = upstreamSrc;
-    hash = "sha256-I7PiEiH8YPSydcltke38XC7vDP2M5SrG9ubBVsw3v3c=";
+    inherit (finalAttrs) src;
+    hash = "sha256-A0nb3jV8GuUsnr2K694uLMwD+MLyAys18AgaYUJt/HY=";
   };

   prePatch = ''
@@ -33,7 +34,7 @@
 
   preConfigure = ''
     mkdir -p packages/generated
-    echo "export const GIT_COMMIT_INFO = { commitHash: '${upstreamSrc.rev}' };" > packages/generated/git-commit.ts
+    echo "export const GIT_COMMIT_INFO = { commitHash: '$(cat COMMIT)' };" > packages/generated/git-commit.ts
   '';

```
