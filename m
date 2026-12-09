From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modrinth-app-unwrapped: 0.21.6 -> 0.24.0
Date: Wed, 09 Dec 2026 03:18:33 +0000
Message-ID: <590449.c7539116943@nixpkgs.nixlore.dev>
In-Reply-To: <590449@nixpkgs.nixlore.dev>
References: <590449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590449#issuecomment-7539116943
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gradleUpdateScript` resolves the second `cd` relative to `packages/app-lib/java` and exits with 1.
With the suggested changes it finishes and `deps.json` matches the one in the PR.

gradleUpdateScript diff
```diff
diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -148,11 +148,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook preBuild
     runHook preGradleUpdate
 
-    cd packages/app-lib/java
+    pushd packages/app-lib/java
     gradle nixDownloadDeps
+    popd
 
-    cd packages/modrinth-sandbox/agent
+    pushd packages/modrinth-sandbox/agent
     gradle nixDownloadDeps
+    popd
 
     runHook postGradleUpdate
   '';
```
