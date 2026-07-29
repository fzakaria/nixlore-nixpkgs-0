From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.webdriver: remove
Date: Wed, 29 Jul 2026 12:56:35 +0000
Message-ID: <547081.patch.249b6da60a4f@nixpkgs.nixlore.dev>
In-Reply-To: <547081@nixpkgs.nixlore.dev>
References: <547081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547081/commits/249b6da60a4fab68937f6d738ebe1930819dc28e
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix     |  6 ++-
 .../beam-modules/webdriver/default.nix        | 51 -------------------
 2 files changed, 5 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/beam-modules/webdriver/default.nix

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 4f21710b070d..606a0af877d8 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   pkgs,
   erlang,
@@ -88,7 +89,6 @@ let
       # Non hex packages. Examples how to build Rebar/Mix packages with and
       # without helper functions buildRebar3 and buildMix.
       hex = callPackage ./hex { };
-      webdriver = callPackage ./webdriver { };
 
       inherit (callPackages ./hooks { })
         beamCopySourceHook
@@ -99,6 +99,10 @@ let
         rebar3CompileHook
         rebarDevendorPatchHook
         ;
+
+    }
+    // lib.optionalAttrs config.allowAliases {
+      webdriver = throw "'beamPackages.webdriver' has been removed."; # added 2026-07-29
     };
 in
 makeExtensible packages
diff --git a/pkgs/development/beam-modules/webdriver/default.nix b/pkgs/development/beam-modules/webdriver/default.nix
deleted file mode 100644
index f8abc24c14ed..000000000000
--- a/pkgs/development/beam-modules/webdriver/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  writeText,
-  erlang,
-}:
-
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
-    stdenv.mkDerivation {
-      pname = "webdriver";
-      version = "0.pre+unstable=2015-02-08";
-
-      src = fetchFromGitHub {
-        owner = "Quviq";
-        repo = "webdrv";
-        rev = "7ceaf1f67d834e841ca0133b4bf899a9fa2db6bb";
-        sha256 = "1pq6pmlr6xb4hv2fvmlrvzd8c70kdcidlgjv4p8n9pwvkif0cb87";
-      };
-
-      setupHook = writeText "setupHook.sh" ''
-        addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
-      '';
-
-      buildInputs = [ erlang ];
-
-      installFlags = [ "PREFIX=$(out)/lib/erlang/lib" ];
-
-      meta = {
-        description = "WebDriver implementation in Erlang";
-        license = lib.licenses.mit;
-        homepage = "https://github.com/Quviq/webdrv";
-        maintainers = with lib.maintainers; [ ericbmerritt ];
-      };
-
-      passthru = {
-        env = shell self;
-      };
-
-    };
-in
-lib.fix pkg
