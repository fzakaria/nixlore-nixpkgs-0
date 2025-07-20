From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] discord: Add update script which updates all variants
Date: Sun, 20 Jul 2025 14:40:01 +0000
Message-ID: <426948.patch.fbcada49650b@nixpkgs.nixlore.dev>
In-Reply-To: <426948@nixpkgs.nixlore.dev>
References: <426948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426948/commits/fbcada49650bf8cebde016020a2b8e745ad854f4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/darwin.nix     |  4 +-
 .../instant-messengers/discord/default.nix    | 46 ++++++++++++++++++-
 .../instant-messengers/discord/linux.nix      |  4 +-
 pkgs/top-level/all-packages.nix               |  8 ++--
 4 files changed, 55 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
index 179d0651a839..ea4b230ce2fe 100644
--- a/pkgs/applications/networking/instant-messengers/discord/darwin.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
@@ -13,6 +13,7 @@
   python3,
   runCommand,
   branch,
+  updateScript,
   withOpenASAR ? false,
   openasar,
   withVencord ? false,
@@ -92,7 +93,8 @@ stdenv.mkDerivation {
   passthru = {
     # make it possible to run disableBreakingUpdates standalone
     inherit disableBreakingUpdates;
-    updateScript = writeScript "discord-update-script" ''
+    inherit updateScript;
+    actualUpdateScript = writeScript "discord-update-script" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p curl gnugrep common-updater-scripts
       set -x
diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 514b4f2122c6..d0a79bf82363 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -4,6 +4,7 @@
   fetchurl,
   lib,
   stdenv,
+  writeScript,
 }:
 let
   versions =
@@ -87,6 +88,44 @@ let
   };
   package = if stdenv.hostPlatform.isLinux then ./linux.nix else ./darwin.nix;
 
+  updateScript = writeScript "discord-update-all-script" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p git
+    set -euo pipefail
+
+    packages=(
+        discord
+        discord-ptb
+        discord-canary
+        discord-development
+        pkgsCross.aarch64-darwin.discord
+        pkgsCross.aarch64-darwin.discord-ptb
+        pkgsCross.aarch64-darwin.discord-canary
+        pkgsCross.aarch64-darwin.discord-development
+    )
+
+    for d in "''${packages[@]}"; do
+        nix-shell maintainers/scripts/update.nix \
+            --argstr commit true \
+            --argstr skip-prompt true \
+            --arg get-script 'pkg: pkg.actualUpdateScript or null' \
+            --argstr package "$d"
+    done
+
+    commit_amount="$(git rev-list --count master..HEAD)"
+
+    if [[ $commit_amount -eq 0 ]]; then
+        echo "No updates"
+        exit 0
+    fi
+
+    commit_msgs="$(git log -n $commit_amount --reverse --pretty=format:'%s%n%n%b' | sed '/^$/N;/^\n$/D')"
+
+    git reset --soft HEAD~"$commit_amount"
+
+    git commit -m "discord: Update all" -m "$commit_msgs"
+  '';
+
   packages = (
     builtins.mapAttrs
       (
@@ -94,7 +133,12 @@ let
         callPackage package (
           value
           // {
-            inherit src version branch;
+            inherit
+              src
+              version
+              branch
+              updateScript
+              ;
             meta = meta // {
               mainProgram = value.binaryName;
             };
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 8646fc8d7417..14777db99c5d 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -57,6 +57,7 @@
   speechd-minimal,
   wayland,
   branch,
+  updateScript,
   withOpenASAR ? false,
   openasar,
   withVencord ? false,
@@ -232,7 +233,8 @@ stdenv.mkDerivation rec {
   passthru = {
     # make it possible to run disableBreakingUpdates standalone
     inherit disableBreakingUpdates;
-    updateScript = writeScript "discord-update-script" ''
+    inherit updateScript;
+    actualUpdateScript = writeScript "discord-update-script" ''
       #!/usr/bin/env nix-shell
       #!nix-shell -i bash -p curl gnugrep common-updater-scripts
       set -eou pipefail;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e78836e06813..4a8de040ff15 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16404,25 +16404,25 @@ with pkgs;
   # Overriding does not work when using callPackage on discord using import instead. (https://github.com/NixOS/nixpkgs/pull/179906)
   discord = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
+    inherit (pkgs) callPackage fetchurl writeScript;
     branch = "stable";
   };
 
   discord-ptb = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
+    inherit (pkgs) callPackage fetchurl writeScript;
     branch = "ptb";
   };
 
   discord-canary = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
+    inherit (pkgs) callPackage fetchurl writeScript;
     branch = "canary";
   };
 
   discord-development = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl;
+    inherit (pkgs) callPackage fetchurl writeScript;
     branch = "development";
   };
 
