From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-safehouse: 0.11.0 -> 0.13.1
Date: Tue, 01 Dec 2026 18:34:05 +0000
Message-ID: <596214.patch.1cf9d7277577@nixpkgs.nixlore.dev>
In-Reply-To: <596214@nixpkgs.nixlore.dev>
References: <596214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596214/commits/1cf9d72775778856488e549bd3350b076204c898
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eugene1g/agent-safehouse/releases/tag/v0.13.1

Declare the runtime Bash interpreter so fixup patches the generated script. Keep PATH during the version check so startup can find dirname.

Assisted-by: Codex (gpt-6.2-sol)
---
 doc/release-notes/rl-2611.section.md        | 2 ++
 pkgs/by-name/ag/agent-safehouse/package.nix | 8 ++++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0fcee2392c7d..e2f45bb57bf5 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -435,6 +435,8 @@
 
 - `terminal-notifier` was updated from version 2.0.0 to version 3.1.0 which adds native support for Apple silicon. See the "[Differences from version 2](https://github.com/julienXX/terminal-notifier#differences-from-version-2)" for more details.
 
+- `agent-safehouse` now blocks `open` and restricts access to host process arguments and environments by default. It also restricts access to Python publishing credentials and prevents global `uv` tool installs and upgrades inside the sandbox. See the upstream upgrade notes for [0.12.0](https://github.com/eugene1g/agent-safehouse/releases/tag/v0.12.0#upgrade-notes) and [0.13.0](https://github.com/eugene1g/agent-safehouse/releases/tag/v0.13.0#upgrade-notes).
+
 - The deprecated `appimageTools.extractType1`, `appimageTools.extractType2`, and `appimageTools.wrapType1` aliases now emit warnings. Use `appimageTools.extract` and `appimageTools.wrapType2` instead.
 
 - netbox plugins have been moved from the python3Packages to the netboxPlugins package set.
diff --git a/pkgs/by-name/ag/agent-safehouse/package.nix b/pkgs/by-name/ag/agent-safehouse/package.nix
index c07c75768503..c52f6d9317b4 100644
--- a/pkgs/by-name/ag/agent-safehouse/package.nix
+++ b/pkgs/by-name/ag/agent-safehouse/package.nix
@@ -1,4 +1,5 @@
 {
+  bashNonInteractive,
   lib,
   stdenvNoCC,
   fetchFromGitHub,
@@ -8,13 +9,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "safehouse";
-  version = "0.11.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "eugene1g";
     repo = "agent-safehouse";
     rev = "v" + version;
-    hash = "sha256-2GWxh5J9qqudc2QM/CACXpqJLcNULKSfTAHBzR++UAE=";
+    hash = "sha256-stVZ6iQWXzFAid1nJqXtE3b5Rx2Euku2Kp39aVViqiM=";
   };
 
   postPatch = "patchShebangs scripts bin";
@@ -22,6 +23,8 @@ stdenvNoCC.mkDerivation rec {
   strictDeps = true;
   __structuredAttrs = true;
 
+  buildInputs = [ bashNonInteractive ];
+
   passthru.updateScript = nix-update-script { };
 
   buildPhase = ''
@@ -40,6 +43,7 @@ stdenvNoCC.mkDerivation rec {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckKeepEnvironment = "PATH";
 
   meta = {
     description = "Sandbox your local AI agents so they can read/write only what they need";
