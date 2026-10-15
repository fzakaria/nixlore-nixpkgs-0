From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.hex: refactor to use buildMix
Date: Thu, 15 Oct 2026 13:53:48 +0000
Message-ID: <574465.patch.f97e90b05773@nixpkgs.nixlore.dev>
In-Reply-To: <574465@nixpkgs.nixlore.dev>
References: <574465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574465/commits/f97e90b05773a993a3f7ab192e7e62d68cb0bbb3
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hex is special since it's used to get other modules, but it's still a mix library.

Assisted-By: OpenAI GPT-6.1 Sol high in omp/18.16.0
---
 pkgs/development/beam-modules/build-mix.nix   | 28 +++---
 pkgs/development/beam-modules/hex/default.nix | 97 ++++++-------------
 2 files changed, 46 insertions(+), 79 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index a4bf7a7a3203..9091f07752be 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -35,6 +35,8 @@ lib.extendMkDerivation {
       # among other things to keep builds more reproducible. See their docs for more:
       # https://www.erlang.org/doc/man/compile
       erlangDeterministicBuilds ? true,
+
+      enableHex ? true,
       ...
     }@args:
     {
@@ -74,17 +76,21 @@ lib.extendMkDerivation {
         addToSearchPath ERL_LIBS "$1/lib/erlang/lib"
       '';
 
-      nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
-        erlang
-        elixir
-        hex
-
-        beamCopySourceHook
-        beamModuleInstallHook
-        mixBuildDirHook
-        mixCompileHook
-        mixAppConfigPatchHook
-      ];
+      nativeBuildInputs =
+        (args.nativeBuildInputs or [ ])
+        ++ [
+          erlang
+          elixir
+
+          beamCopySourceHook
+          beamModuleInstallHook
+          mixBuildDirHook
+          mixCompileHook
+          mixAppConfigPatchHook
+        ]
+        ++ lib.optionals enableHex [
+          hex
+        ];
 
       propagatedBuildInputs = (args.propagatedBuildInputs or [ ]) ++ beamDeps;
 
diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index 46067987cf55..2fb54f806506 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -1,73 +1,34 @@
 {
-  lib,
-  stdenv,
+  buildMix,
   cacert,
   fetchFromGitHub,
-  writeText,
-  elixir,
+  lib,
 }:
 
-let
-  shell =
-    drv:
-    stdenv.mkDerivation {
-      name = "interactive-shell-${drv.name}";
-      buildInputs = [ drv ];
-    };
-
-  pkg =
-    self:
-    stdenv.mkDerivation rec {
-      pname = "hex";
-      version = "2.6.0";
-
-      src = fetchFromGitHub {
-        owner = "hexpm";
-        repo = "hex";
-        rev = "v${version}";
-        sha256 = "sha256-13WsOshHhGK+Df/Lr6GqaOFvttcLrk7cbTS1NsQXMvY=";
-      };
-
-      postPatch = ''
-        cp ${cacert}/etc/ssl/certs/ca-bundle.crt lib/hex/http/ca-bundle.crt
-      '';
-
-      setupHook = writeText "setupHook.sh" ''
-        addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
-      '';
-
-      dontStrip = true;
-
-      buildInputs = [ elixir ];
-
-      buildPhase = ''
-        runHook preBuild
-        export HEX_OFFLINE=1
-        export HEX_HOME=./
-        export MIX_ENV=prod
-        mix compile
-        runHook postBuild
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        mkdir -p $out/lib/erlang/lib
-        cp -r ./_build/prod/lib/hex $out/lib/erlang/lib/
-
-        runHook postInstall
-      '';
-
-      meta = {
-        description = "Package manager for the Erlang VM https://hex.pm";
-        license = lib.licenses.mit;
-        homepage = "https://github.com/hexpm/hex";
-        maintainers = with lib.maintainers; [ ericbmerritt ];
-      };
-
-      passthru = {
-        env = shell self;
-      };
-    };
-in
-lib.fix pkg
+buildMix (finalAttrs: {
+  name = "hex";
+  version = "2.6.0";
+
+  src = fetchFromGitHub {
+    owner = "hexpm";
+    repo = "hex";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-13WsOshHhGK+Df/Lr6GqaOFvttcLrk7cbTS1NsQXMvY=";
+  };
+
+  # Hex must bootstrap without depending on itself.
+  enableHex = false;
+
+  postPatch = ''
+    cp ${cacert}/etc/ssl/certs/ca-bundle.crt lib/hex/http/ca-bundle.crt
+  '';
+
+  meta = {
+    description = "Package manager for the Erlang VM";
+    homepage = "https://github.com/hexpm/hex";
+    changelog = "https://github.com/hexpm/hex/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ericbmerritt ];
+    teams = [ lib.teams.beam ];
+  };
+})
