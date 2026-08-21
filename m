From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.expert: 0.1.8 -> 0.1.9
Date: Fri, 21 Aug 2026 20:12:28 +0000
Message-ID: <555187.patch.3e7bc0a3e6d1@nixpkgs.nixlore.dev>
In-Reply-To: <555187@nixpkgs.nixlore.dev>
References: <555187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555187/commits/3e7bc0a3e6d1952b46ffdeb889866d25cad28a14
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/expert-lsp/expert/blob/v0.1.9/CHANGELOG.md
---
 .../beam-modules/expert/default.nix           | 78 ++++++++-----------
 1 file changed, 31 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index b39705cb7ede..65f7b739e012 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -1,43 +1,27 @@
 {
-  _experimental-update-script-combinators,
   erlang,
   fetchFromGitHub,
   fetchMixDeps,
-  gnused,
   lib,
   mixRelease,
-  nix-update-script,
-  nurl,
+  nix-update,
   writeShellApplication,
 }:
-let
-  version = "0.1.8";
+
+mixRelease (finalAttrs: {
+  pname = "expert";
+  version = "0.1.9";
 
   src = fetchFromGitHub {
     owner = "expert-lsp";
     repo = "expert";
-    tag = "v${version}";
-    hash = "sha256-2dZ3ve1ksdI1atjA6mxipwPYOr0yEZeKWhteSfMeL48=";
-  };
-
-  engineDeps = fetchMixDeps {
-    pname = "mix-deps-expert-engine";
-
-    inherit src version;
-    hash = "sha256-evYg/yRk6ymV75kuWpY0pFODWWopozjnFHUa9MOFN/A=";
-
-    preConfigure = ''
-      cd apps/engine
-    '';
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-TcYSO+CY4ZC4uC6k5OhKFKwv70preoILHAan3KZlUqQ=";
   };
-in
-mixRelease rec {
-  pname = "expert";
-  inherit src version;
 
   mixFodDeps = fetchMixDeps {
-    pname = "mix-deps-${pname}";
-    inherit src version;
+    pname = "mix-deps-${finalAttrs.pname}";
+    inherit (finalAttrs) src version;
     hash = "sha256-N2krs4NNWytrN3K8lR5IGGroXVNuBzjks6IoD9D1rPM=";
 
     preConfigure = ''
@@ -47,8 +31,19 @@ mixRelease rec {
 
   mixReleaseName = "plain";
 
+  engineDeps = fetchMixDeps {
+    pname = "mix-deps-expert-engine";
+
+    inherit (finalAttrs) src version;
+    hash = "sha256-evYg/yRk6ymV75kuWpY0pFODWWopozjnFHUa9MOFN/A=";
+
+    preConfigure = ''
+      cd apps/engine
+    '';
+  };
+
   preConfigure = ''
-    ln -sv ${engineDeps} apps/engine/deps
+    ln -sv ${finalAttrs.engineDeps} apps/engine/deps
 
     cd apps/expert
   '';
@@ -62,30 +57,19 @@ mixRelease rec {
   removeCookie = false;
 
   passthru = {
-    inherit engineDeps;
-
-    updateScript = _experimental-update-script-combinators.sequence [
-      (nix-update-script { })
-      (lib.getExe (writeShellApplication {
-        name = "expert-update-engine";
-        runtimeInputs = [
-          gnused
-          nurl
-        ];
-        text = ''
-          nixpkgs="$(git rev-parse --show-toplevel)"
-          engineHashOld=${engineDeps.hash}
-          engineHashNew=$(nurl -e "(import $nixpkgs/. { }).$UPDATE_NIX_ATTR_PATH.engineDeps")
-          echo "$UPDATE_NIX_ATTR_PATH.engineDeps.hash" >&2
-          sed -i "s|$engineHashOld|$engineHashNew|" "$nixpkgs"/pkgs/development/beam-modules/expert/default.nix
-        '';
-      }))
-    ];
+    updateScript = lib.getExe (writeShellApplication {
+      name = "expert-update-script";
+      runtimeInputs = [ nix-update ];
+      text = ''
+        nix-update beamPackages.expert
+        nix-update beamPackages.expert.engineDeps
+      '';
+    });
   };
 
   meta = {
     homepage = "https://github.com/expert-lsp/expert";
-    changelog = "https://github.com/expert-lsp/expert/blob/v0.1.1/CHANGELOG.md";
+    changelog = "https://github.com/expert-lsp/expert/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = "Official Elixir Language Server Protocol implementation";
     longDescription = ''
       Expert is the official language server implementation for the Elixir programming language.
@@ -95,4 +79,4 @@ mixRelease rec {
     mainProgram = "expert";
     teams = [ lib.teams.beam ];
   };
-}
+})
