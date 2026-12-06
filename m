From: =?utf-8?q?Ga=C3=ABl_James?= <gaeljames@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-swap: 276 -> 279
Date: Sun, 06 Dec 2026 20:48:34 +0000
Message-ID: <598454.patch.94865d3a54ae@nixpkgs.nixlore.dev>
In-Reply-To: <598454@nixpkgs.nixlore.dev>
References: <598454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598454/commits/94865d3a54ae1ce799289cd580620e1ec50c3644
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v277
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v278
Changelog: https://www.github.com/mostlygeek/llama-swap/releases/tag/v279
---
 pkgs/by-name/ll/llama-swap/package.nix | 6 ++++--
 pkgs/by-name/ll/llama-swap/ui.nix      | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ll/llama-swap/package.nix b/pkgs/by-name/ll/llama-swap/package.nix
index 0c0c7b577ead..327f3e759db0 100644
--- a/pkgs/by-name/ll/llama-swap/package.nix
+++ b/pkgs/by-name/ll/llama-swap/package.nix
@@ -21,7 +21,7 @@ let
 in
 buildGo127Module (finalAttrs: {
   pname = "llama-swap";
-  version = "276";
+  version = "279";
 
   outputs = [
     "out"
@@ -35,7 +35,7 @@ buildGo127Module (finalAttrs: {
     owner = "mostlygeek";
     repo = "llama-swap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DP3aYg1cQ4jZKtELBTu9fO7T3mgoRdSLoclUKO9k+XE=";
+    hash = "sha256-HU121B0nnbhuFB7IPWU8k3GKDJ2FC/Y3hM9Lf+HjUHY=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -93,6 +93,8 @@ buildGo127Module (finalAttrs: {
     "misc/benchmark-chatcompletion"
     # testing tool for the performance monitoring code
     "cmd/monitor-test"
+    # debugging/testing tool that runs the performance monitors standalone
+    "cmd/perftool"
     # development tool that archives source for docbot's code__* tools
     # (run via `go tool gensource`); not a user-facing binary
     "docbot/gensource"
diff --git a/pkgs/by-name/ll/llama-swap/ui.nix b/pkgs/by-name/ll/llama-swap/ui.nix
index ae899db2388e..eb5f71f725d1 100644
--- a/pkgs/by-name/ll/llama-swap/ui.nix
+++ b/pkgs/by-name/ll/llama-swap/ui.nix
@@ -7,7 +7,7 @@
 buildNpmPackage (finalAttrs: {
   pname = "${llama-swap.pname}-ui";
   inherit (llama-swap) version src;
-  npmDepsHash = "sha256-GQiBiP5UvrCJeiiHf6JA+PcKhg/SSCQIyECvIsr2/KM=";
+  npmDepsHash = "sha256-VDw00KHXSyShQgMXop4+3lSDcXMtQmdMeOak9HX8msk=";
 
   postPatch = ''
     substituteInPlace vite.config.ts \
