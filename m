From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] llama-swap: 268 -> 275
Date: Sun, 06 Dec 2026 17:28:22 +0000
Message-ID: <598381.patch.16a8de68f415@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/16a8de68f415820e3a9af8d9c28c8ffa88169f60
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v269
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v270
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v271
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v272
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v273
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v274
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v275
---
 pkgs/by-name/ll/llama-swap/package.nix | 11 ++++++++---
 pkgs/by-name/ll/llama-swap/ui.nix      |  2 +-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index 87800b47742d..e0283c6c53ad 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "llama-swap";
-  version = "268";
+  version = "275";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGo127Module (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nwH4AMiC5b4elrG9m/HExOYM8P3r1YaWghPXUpoW/xU=";
+    hash = "sha256-DsoBENlTUdXwDweQJzgtKNS6yawSq173xwfgAsBmsJ0=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -48,7 +48,7 @@ buildGo127Module (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-nauMUxfDugvYnA74eVm8jaUt+l1V7gNvL89f6l2Ls8w=";
+  vendorHash = "sha256-ESaG4DYGGlK+tPM9qHMcDSI0TLkg+DdMC6E8ik0jxIw=";
 
   # Upstream only embeds the UI when this build tag is set.
   tags = lib.optionals withUI [ "embed_ui" ];
@@ -93,6 +93,11 @@ buildGo127Module (finalAttrs: {
     "misc/benchmark-chatcompletion"
     # testing tool for the performance monitoring code
     "cmd/monitor-test"
+    # development tool that archives source for docbot's code__* tools
+    # (run via `go tool gensource`); not a user-facing binary
+    "docbot/gensource"
+    # development tool run via `go generate ./docs`; not a user-facing binary
+    "docs/gen"
   ]
   ++ lib.optionals finalAttrs.doCheck [
     # some tests expect to execute `simple-something`; if it can't be executed
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index 135daeb4599e..f928a05ec3ba 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -7,7 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "${llama-swap.pname}-ui";
   inherit (llama-swap) version src;
-  npmDepsHash = "sha256-lmhRJ8275PIQ+7vHdr9aZ31lYeXUkXrWnlvuwOadjRQ=";
+  npmDepsHash = "sha256-vUYkqIfHE7nbpbDVMk8tCOQOP5c9rdr8dGBBBBKj0rc=";
 
   postPatch = ''
     substituteInPlace vite.config.ts \
