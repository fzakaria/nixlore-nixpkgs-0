From: "Shiven Garia" <shivengaria@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradle.fetchDeps: add overrideDeps parameter
Date: Sat, 21 Mar 2026 13:40:53 +0000
Message-ID: <501947.patch.f9fa1005c207@nixpkgs.nixlore.dev>
In-Reply-To: <501947@nixpkgs.nixlore.dev>
References: <501947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501947/commits/f9fa1005c2073f353ea1acc6b5bf26ebb18b905d
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Gradle packages depend on URLs whose content changes
frequently (e.g., snapshot indices), causing the hash in
deps.json to become stale. Add an overrideDeps parameter that
lets users transform the decompressed dependency map before
fetching, allowing them to remove, replace, or redirect
specific URLs.

Fixes #501643
---
 doc/languages-frameworks/gradle.section.md    | 39 +++++++++++++++++++
 .../build-managers/gradle/fetch-deps.nix      |  4 +-
 2 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
index 8f3659d3dd6d..173d619b9075 100644
--- a/doc/languages-frameworks/gradle.section.md
+++ b/doc/languages-frameworks/gradle.section.md
@@ -140,6 +140,45 @@ The update script does the following:
   package, can be absolute). In nixpkgs, it's discouraged to have the
   lockfiles be named anything other than `deps.json`. Consider creating
   subdirectories if your package requires multiple `deps.json` files.
+- `overrideDeps` - a function that transforms the decompressed
+  dependency map before fetching. Defaults to `lib.id` (no-op). The
+  function receives an attrset of
+  `{ url = { hash = "sha256-..."; }; ... }` and must return a modified
+  version. This is useful for dependencies with URLs whose content
+  changes frequently (e.g., snapshot indices), where the hash in
+  `deps.json` becomes stale.
+
+## Overriding Dependencies {#gradle-overriding-deps}
+
+Some Gradle dependencies have URLs that change content frequently
+(e.g., snapshot indices). When this happens, the hash in `deps.json`
+becomes stale and the build breaks. Rather than constantly updating the
+lockfile, you can use `overrideDeps` to modify the resolved dependency
+map at build time.
+
+Remove a volatile URL:
+
+```nix
+mitmCache = gradle.fetchDeps {
+  inherit (finalAttrs) pname;
+  data = ./deps.json;
+  overrideDeps = deps: removeAttrs deps [
+    "https://repo.example.com/snapshots/com/example/play-sdk/index/snapshot.gz"
+  ];
+};
+```
+
+Replace a hash:
+
+```nix
+mitmCache = gradle.fetchDeps {
+  inherit (finalAttrs) pname;
+  data = ./deps.json;
+  overrideDeps = deps: deps // {
+    "https://example.com/artifact.jar" = { hash = "sha256-newHash..."; };
+  };
+};
+```
 
 ## Environment {#gradle-environment}
 
diff --git a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
index 9bb4686072fa..17a9a1f4c41b 100644
--- a/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
+++ b/pkgs/development/tools/build-managers/gradle/fetch-deps.nix
@@ -22,6 +22,8 @@ in
   # redirect stdout to stderr to allow the update script to be used with update script combinators
   silent ? true,
   useBwrap ? stdenv.hostPlatform.isLinux,
+  # function to override the decompressed dependency map before fetching
+  overrideDeps ? lib.id,
 }@attrs:
 
 let
@@ -254,7 +256,7 @@ let
             };
       };
 
-  finalData = visitAttrs { } [ ] data';
+  finalData = overrideDeps (visitAttrs { } [ ] data');
 in
 mitm-cache.fetch {
   name = "${pkg.pname or pkg.name}-deps";
