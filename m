From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: allow nixpkgs derivations to substitute maven deps at build time
Date: Mon, 25 May 2026 08:43:50 +0000
Message-ID: <523913.c4532892712@nixpkgs.nixlore.dev>
In-Reply-To: <523913@nixpkgs.nixlore.dev>
References: <523913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523913#issuecomment-4532892712
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an example, here is a diff for building `smithy-cli` by overriding the `commons-logging` dep by the nixpkgs version instead. Running `nix show-derivation` on the resulting derivation showed me `commons-logging-1.3.6.drv` as an input and no `commons-logging-1.2.jar.drv`. Proof that the original `fetchUrl` was dropped and the nixpkgs derivation was substituted.

Details
```diff
diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
index 5bfc3620acb3..f93a599320e6 100644
--- a/pkgs/by-name/sm/smithy-cli/package.nix
+++ b/pkgs/by-name/sm/smithy-cli/package.nix
@@ -9,6 +9,7 @@
   testers,
   runCommand,
   writeText,
+  commons-logging,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,6 +35,17 @@ stdenv.mkDerivation (finalAttrs: {
   mitmCache = gradle.fetchDeps {
     inherit (finalAttrs) pname;
     data = ./deps.json;
+    # Use the nixpkgs commons-logging in place of the Maven-fetched 1.2 jar.
+    # Demonstrates the localDeps injection mechanism.
+    localDeps = [
+      {
+        drv = commons-logging;
+        groupId = "commons-logging";
+        artifactId = "commons-logging";
+        version = "1.2";
+        jarPath = "share/java/commons-logging-1.3.6.jar";
+      }
+    ];
   };
 
   # Only build the shadowJar for smithy-cli, skip native image tasks that
```
