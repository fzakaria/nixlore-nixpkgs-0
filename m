From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/pnpmBuildHook: add nix highlighting and fix dontPnpmBuild example
Date: Sat, 13 Jun 2026 21:16:12 +0000
Message-ID: <531476.patch.b5f377106268@nixpkgs.nixlore.dev>
In-Reply-To: <531476@nixpkgs.nixlore.dev>
References: <531476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531476/commits/b5f377106268ee7dd0d1ccdb188d37c52d324266
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/pnpm.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
index b00e7bfe81ff..58c966a4dbdf 100644
--- a/doc/hooks/pnpm.section.md
+++ b/doc/hooks/pnpm.section.md
@@ -7,7 +7,7 @@ The `pnpmBuildHook` in Nixpkgs overrides the default build phase for building pa
 :::{.example #ex-pnpm-build-hook}
 ## pnpmBuildHook example code snippet {#pnpm-build-hook-code-snippet}
 
-```
+```nix
 {
   lib,
   stdenv,
@@ -94,7 +94,7 @@ Controls the flags pass only to the pnpm build script invocation.
 
 Disables automatically running `pnpmBuildHook`. The build can still be run manually if needed, for example:
 
-```
+```nix
 {
   lib,
   rustPlatform,
@@ -123,9 +123,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
-    fetcherversion = 3;
+    fetcherversion = 4;
     hash = lib.fakeHash;
-  }
+  };
 
   dontPnpmBuild = true;
   postBuild = ''
