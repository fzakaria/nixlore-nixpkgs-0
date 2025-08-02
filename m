From: "Asherah Connor" <ashe@kivikakk.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMix: default to removing target config
Date: Sat, 02 Aug 2025 03:00:37 +0000
Message-ID: <430275.patch.6c8c88c62295@nixpkgs.nixlore.dev>
In-Reply-To: <430275@nixpkgs.nixlore.dev>
References: <430275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430275/commits/6c8c88c6229534778cfa03a8a1fd83aa198a79de
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See previous discussion at https://github.com/NixOS/nixpkgs/pull/429770.
cc @adamcstephens.

This is equivalent to giving `appConfigPath` an empty directory, but
expresses intent better (and doesn't require throwing an empty directory
into the store).

The Elixir ecosystem assumes [1] that dependencies are compiled without
their config; the `config/` directory is therefore used in library-only
projects to supply config values only intended for use when _developing_
them.  This leads to errors only seen in Nix when compile-time config
lacks runtime equivalents in end-user applications (per the whole
conversation at [1]).

Right now, the only way to get `buildMix` to build without config is to
manually remove the target's config directory in a hook/override, or (as
above) give `appConfigPath` an empty directory.  This PR adds a clearer
mechanism, and makes it the default.

[1] https://github.com/dashbitco/lazy_html/pull/11#issuecomment-3138715485

Tested with a `mix2nix`-using package that this functions as expected,
and with some `deps_nix`-using ones that `appConfigPath` still does too.
---
 pkgs/development/beam-modules/build-mix.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 672054a6640b..7903647ef43d 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -25,12 +25,15 @@
   meta ? { },
   enableDebugInfo ? false,
   mixEnv ? "prod",
+  removeConfig ? true,
   # A config directory that is considered for all the dependencies of an app, typically in $src/config/
   # This was initially added, as some of Mobilizon's dependencies need to access the config at build time.
   appConfigPath ? null,
   ...
 }@attrs:
 
+assert appConfigPath != null -> removeConfig;
+
 let
   shell =
     drv:
@@ -79,10 +82,17 @@ let
             runHook preConfigure
 
             ${./mix-configure-hook.sh}
+            ${lib.optionalString (removeConfig && isNull appConfigPath)
+              # By default, we don't want to include whatever config a dependency brings; per
+              # https://hexdocs.pm/elixir/main/Config.html, config is application specific.
+              ''
+                rm -rf config
+                mkdir config
+              ''
+            }
             ${lib.optionalString (!isNull appConfigPath)
-              # Due to https://hexdocs.pm/elixir/main/Config.html the config directory
-              # of a library seems to be not considered, as config is always
-              # application specific. So we can safely delete it.
+              # Some more tightly-coupled dependencies do depend on the config of the application
+              # they're being built for.
               ''
                 rm -rf config
                 cp -r ${appConfigPath} config
