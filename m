From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] beamPackages.buildRebar3: enable __structuredAttrs and strictDeps
Date: Fri, 28 Aug 2026 18:58:20 +0000
Message-ID: <557472.patch.9eaaf915bad6@nixpkgs.nixlore.dev>
In-Reply-To: <557472@nixpkgs.nixlore.dev>
References: <557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557472/commits/9eaaf915bad6ca45b4cb73b11052d14e26cbecec
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/beam-modules/build-rebar3.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 1145905996bc..a202f9a0303b 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -44,6 +44,9 @@ lib.extendMkDerivation {
       name = "erlang${erlang.version}-${args.name}-${finalAttrs.version}";
 
       nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
+        erlang
+        rebar3Custom
+
         rebarDevendorPatchHook
         beamCopySourceHook
         beamModuleInstallHook
@@ -51,14 +54,15 @@ lib.extendMkDerivation {
       ];
 
       buildInputs = (args.buildInputs or [ ]) ++ [
-        erlang
-        rebar3Custom
         openssl
         libyaml
       ];
 
       propagatedBuildInputs = lib.unique beamDeps;
 
+      __structuredAttrs = true;
+      strictDeps = true;
+
       env = {
         ERL_COMPILER_OPTIONS =
           let
