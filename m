From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] beamPackages.buildMix: enable __structuredAttrs and strictDeps
Date: Fri, 28 Aug 2026 18:58:19 +0000
Message-ID: <557472.patch.8a03241500f2@nixpkgs.nixlore.dev>
In-Reply-To: <557472@nixpkgs.nixlore.dev>
References: <557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557472/commits/8a03241500f2e777934fd9e5367c4cf03422716c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/development/beam-modules/build-mix.nix                   | 4 ++++
 .../beam-modules/hooks/beam-module-install-hook.sh            | 2 +-
 .../beam-modules/hooks/mix-app-config-patch-hook.sh           | 2 +-
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 1994f89f3ef1..a159f1881807 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -60,6 +60,9 @@ lib.extendMkDerivation {
       }
       // (args.env or { });
 
+      __structuredAttrs = true;
+      strictDeps = true;
+
       __darwinAllowLocalNetworking = true;
 
       # add to ERL_LIBS so other modules can find at runtime.
@@ -71,6 +74,7 @@ lib.extendMkDerivation {
       '';
 
       nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
+        erlang
         elixir
         hex
 
diff --git a/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh b/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh
index 273a8e622642..b14e600de2e8 100644
--- a/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh
+++ b/pkgs/development/beam-modules/hooks/beam-module-install-hook.sh
@@ -15,7 +15,7 @@ beamModuleInstallHook() {
   local fromDir=(./{ebin,priv,include})
 
   # replace if mix project
-  if [ -n "$MIX_BUILD_PREFIX" ]; then
+  if [ -n "${MIX_BUILD_PREFIX-}" ]; then
     fromDir=(_build/{$MIX_BUILD_PREFIX,shared}/lib/"${beamModuleName}"/{src,ebin,priv,include})
   fi
 
diff --git a/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh b/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh
index e2153db58b4c..1dd80c5e3e76 100644
--- a/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh
+++ b/pkgs/development/beam-modules/hooks/mix-app-config-patch-hook.sh
@@ -9,7 +9,7 @@ mixAppConfigPatchHook() {
   rm -rvf config
 
   # But we still need a way to provide config for deps that need compile time config
-  if [ ! -z "${appConfigPath}" ]; then
+  if [ -n "${appConfigPath-}" ]; then
     ln -sf "${appConfigPath}" config
   fi
 
