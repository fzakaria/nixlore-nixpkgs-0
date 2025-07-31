From: "Asherah Connor" <ashe@kivikakk.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMix: add support for removing target config
Date: Thu, 31 Jul 2025 07:37:21 +0000
Message-ID: <429770.patch.b3d249f4309d@nixpkgs.nixlore.dev>
In-Reply-To: <429770@nixpkgs.nixlore.dev>
References: <429770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429770/commits/b3d249f4309d31e161381827d5fb118222709998
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is equivalent to giving appConfigPath an empty directory, but
expresses intent better (and doesn't require throwing an empty directory
into the store).

The Elixir ecosystem assumes [1] that dependencies are compiled without
their config; the `config/` directory is therefore used in library-only
projects to supply config values only intended for use when _developing_
them.  This leads to errors only seen in Nix when compile-time config
lacks runtime equivalents in end-user applications (per the whole
conversation at [1]).

Right now, the only way to get buildMix to build without config is to
manually remove the target's config directory in a hook/override, or (as
above) give appConfigPath an empty directory.  This PR adds a clearer
mechanism, which would be nice to use from mix2nix et al.

[1] https://github.com/dashbitco/lazy_html/pull/11#issuecomment-3138715485
---
 pkgs/development/beam-modules/build-mix.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 672054a6640b..cb18ca947c9c 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -28,9 +28,12 @@
   # A config directory that is considered for all the dependencies of an app, typically in $src/config/
   # This was initially added, as some of Mobilizon's dependencies need to access the config at build time.
   appConfigPath ? null,
+  removeConfig ? false,
   ...
 }@attrs:
 
+assert removeConfig -> appConfigPath == null;
+
 let
   shell =
     drv:
@@ -88,6 +91,15 @@ let
                 cp -r ${appConfigPath} config
               ''
             }
+            ${lib.optionalString removeConfig
+              # As above, but if we don't have any particular app config to
+              # use. This will be the case when compiling the majority of
+              # (independent) dependencies.
+              ''
+                rm -rf config
+                mkdir config
+              ''
+            }
 
             runHook postConfigure
           '';
