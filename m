From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] beamPackages.buildErlangMk: enable __structuredAttrs and strictDeps
Date: Fri, 28 Aug 2026 18:58:21 +0000
Message-ID: <557472.patch.810589b6f254@nixpkgs.nixlore.dev>
In-Reply-To: <557472@nixpkgs.nixlore.dev>
References: <557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557472/commits/810589b6f25436bd66fd50eaeb110f074b3242d5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/beam-modules/build-erlang-mk.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/build-erlang-mk.nix b/pkgs/development/beam-modules/build-erlang-mk.nix
index bf89298c512d..e4b042e24c82 100644
--- a/pkgs/development/beam-modules/build-erlang-mk.nix
+++ b/pkgs/development/beam-modules/build-erlang-mk.nix
@@ -58,15 +58,19 @@ let
           else
             setupHook;
 
-        buildInputs = buildInputs ++ [
+        nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [
           erlang
           perl
           which
           gitMinimal
           wget
         ];
+        inherit buildInputs;
         propagatedBuildInputs = beamDeps;
 
+        __structuredAttrs = true;
+        strictDeps = true;
+
         buildFlags = [
           "SKIP_DEPS=1"
         ]
@@ -92,7 +96,10 @@ let
             ''
               runHook preBuild
 
-              make $buildFlags "''${buildFlagsArray[@]}"
+              flagsArray=()
+              concatTo flagsArray buildFlags buildFlagsArray
+
+              make "''${flagsArray[@]}"
 
               runHook postBuild
             ''
