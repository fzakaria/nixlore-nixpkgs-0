From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildMix: copy patched source and always remove library config
Date: Fri, 12 Dec 2025 21:55:22 +0000
Message-ID: <470259.patch.af4dac76601a@nixpkgs.nixlore.dev>
In-Reply-To: <470259@nixpkgs.nixlore.dev>
References: <470259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470259/commits/af4dac76601a1fd19105261747bf6122dc06bd2f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix | 48 ++++++++++-----------
 1 file changed, 23 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index d9ff7d120588..35df27f2253f 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -21,20 +21,19 @@
   beamDeps ? [ ],
   propagatedBuildInputs ? [ ],
   postPatch ? "",
+  prePatch ? "",
+  preConfigure ? "",
   compilePorts ? false,
   meta ? { },
   enableDebugInfo ? false,
   mixEnv ? "prod",
   mixTarget ? "host",
-  removeConfig ? true,
   # A config directory that is considered for all the dependencies of an app, typically in $src/config/
   # This was initially added, as some of Mobilizon's dependencies need to access the config at build time.
   appConfigPath ? null,
   ...
 }@attrs:
 
-assert appConfigPath != null -> removeConfig;
-
 let
   shell =
     drv:
@@ -82,27 +81,32 @@ let
         ];
         propagatedBuildInputs = propagatedBuildInputs ++ beamDeps;
 
+        # We don't want to include whatever config a dependency brings; per
+        # https://hexdocs.pm/elixir/main/Config.html, config is application specific.
+        prePatch = ''
+          rm -rf config
+        ''
+        + prePatch
+        + lib.optionalString (!isNull appConfigPath) ''
+          cp -r ${appConfigPath} config
+        '';
+
+        preConfigure =
+          preConfigure
+          +
+          # Copy the source so it can be used by mix projects
+          # do this before building to avoid build artifacts but after patching
+          # to include any modifications
+          ''
+            mkdir -p $out/src
+            cp -r "." "$out/src"
+          '';
+
         configurePhase =
           attrs.configurePhase or ''
             runHook preConfigure
 
             ${./mix-configure-hook.sh}
-            ${lib.optionalString (removeConfig && isNull appConfigPath)
-              # By default, we don't want to include whatever config a dependency brings; per
-              # https://hexdocs.pm/elixir/main/Config.html, config is application specific.
-              ''
-                rm -rf config
-                mkdir config
-              ''
-            }
-            ${lib.optionalString (!isNull appConfigPath)
-              # Some more tightly-coupled dependencies do depend on the config of the application
-              # they're being built for.
-              ''
-                rm -rf config
-                cp -r ${appConfigPath} config
-              ''
-            }
 
             runHook postConfigure
           '';
@@ -135,12 +139,6 @@ let
               fi
             done
 
-            # Copy the source so it can be used by dependent packages. For example,
-            # phoenix applications need the source of phoenix and phoenix_html to
-            # build javascript and css assets.
-            mkdir -p $out/src
-            cp -r "$src/." "$out/src"
-
             runHook postInstall
           '';
 
