From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] discord: Use `_experimental-update-script-combinators.sequence` for updater
Date: Sun, 20 Jul 2025 14:40:02 +0000
Message-ID: <426948.patch.cd0302fe37df@nixpkgs.nixlore.dev>
In-Reply-To: <426948@nixpkgs.nixlore.dev>
References: <426948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426948/commits/cd0302fe37dff7378529f6b1152933ab1e110cde
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/discord/default.nix    | 66 ++++++++++---------
 pkgs/top-level/all-packages.nix               | 28 ++++++--
 2 files changed, 60 insertions(+), 34 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index d0a79bf82363..567cc14c77e8 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -5,6 +5,7 @@
   lib,
   stdenv,
   writeScript,
+  _experimental-update-script-combinators,
 }:
 let
   versions =
@@ -88,43 +89,48 @@ let
   };
   package = if stdenv.hostPlatform.isLinux then ./linux.nix else ./darwin.nix;
 
-  updateScript = writeScript "discord-update-all-script" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p git
-    set -euo pipefail
-
-    packages=(
-        discord
-        discord-ptb
-        discord-canary
-        discord-development
-        pkgsCross.aarch64-darwin.discord
-        pkgsCross.aarch64-darwin.discord-ptb
-        pkgsCross.aarch64-darwin.discord-canary
-        pkgsCross.aarch64-darwin.discord-development
-    )
-
-    for d in "''${packages[@]}"; do
-        nix-shell maintainers/scripts/update.nix \
+  updateScript = _experimental-update-script-combinators.sequence (
+    let
+      update =
+        attr:
+        writeScript "update-${attr}" ''
+          nix-shell maintainers/scripts/update.nix \
             --argstr commit true \
             --argstr skip-prompt true \
             --arg get-script 'pkg: pkg.actualUpdateScript or null' \
-            --argstr package "$d"
-    done
+            --argstr package "${attr}"
+        '';
 
-    commit_amount="$(git rev-list --count master..HEAD)"
+      packages = [
+        "discord"
+        "discord-ptb"
+        "discord-canary"
+        "discord-development"
+        "pkgsCross.aarch64-darwin.discord"
+        "pkgsCross.aarch64-darwin.discord-ptb"
+        "pkgsCross.aarch64-darwin.discord-canary"
+        "pkgsCross.aarch64-darwin.discord-development"
+      ];
+    in
+    (
+      (lib.map (pkg: update pkg) packages)
+      ++ [
+        (writeScript "discord-commit-squash" ''
+          commit_amount="$(git rev-list --count master..HEAD)"
+          if [[ $commit_amount -eq 0 ]]; then
+              echo "No updates"
+              exit 0
+          fi
 
-    if [[ $commit_amount -eq 0 ]]; then
-        echo "No updates"
-        exit 0
-    fi
+          commit_msgs="$(git log -n $commit_amount --reverse --pretty=format:'%s%n%n%b' | sed '/^$/N;/^\n$/D')"
 
-    commit_msgs="$(git log -n $commit_amount --reverse --pretty=format:'%s%n%n%b' | sed '/^$/N;/^\n$/D')"
+          git reset --soft HEAD~"$commit_amount"
 
-    git reset --soft HEAD~"$commit_amount"
-
-    git commit -m "discord: Update all" -m "$commit_msgs"
-  '';
+          git commit -m "discord: Update all" -m "$commit_msgs"
+        '')
+      ]
+    )
+  );
 
   packages = (
     builtins.mapAttrs
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4a8de040ff15..f42b8acc16c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16404,25 +16404,45 @@ with pkgs;
   # Overriding does not work when using callPackage on discord using import instead. (https://github.com/NixOS/nixpkgs/pull/179906)
   discord = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl writeScript;
+    inherit (pkgs)
+      callPackage
+      fetchurl
+      writeScript
+      _experimental-update-script-combinators
+      ;
     branch = "stable";
   };
 
   discord-ptb = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl writeScript;
+    inherit (pkgs)
+      callPackage
+      fetchurl
+      writeScript
+      _experimental-update-script-combinators
+      ;
     branch = "ptb";
   };
 
   discord-canary = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl writeScript;
+    inherit (pkgs)
+      callPackage
+      fetchurl
+      writeScript
+      _experimental-update-script-combinators
+      ;
     branch = "canary";
   };
 
   discord-development = import ../applications/networking/instant-messengers/discord {
     inherit lib stdenv;
-    inherit (pkgs) callPackage fetchurl writeScript;
+    inherit (pkgs)
+      callPackage
+      fetchurl
+      writeScript
+      _experimental-update-script-combinators
+      ;
     branch = "development";
   };
 
