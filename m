From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] beamPackages.mixRelease: move env variables into env for structuredAttrs
Date: Thu, 12 Feb 2026 10:30:41 +0000
Message-ID: <489754.patch.c01477389a1f@nixpkgs.nixlore.dev>
In-Reply-To: <489754@nixpkgs.nixlore.dev>
References: <489754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489754/commits/c01477389a1fbd5784e360b4a32c18536a87710b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/mix-release.nix | 43 ++++++++++---------
 1 file changed, 23 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
index feda1738dbef..27a318085710 100644
--- a/pkgs/development/beam-modules/mix-release.nix
+++ b/pkgs/development/beam-modules/mix-release.nix
@@ -123,28 +123,31 @@ stdenv.mkDerivation (
 
     buildInputs = buildInputs ++ lib.optionals (escriptBinName != null) [ erlang ];
 
-    MIX_ENV = mixEnv;
-    MIX_TARGET = mixTarget;
-    MIX_BUILD_PREFIX = (if mixTarget == "host" then "" else "${mixTarget}_") + "${mixEnv}";
-    MIX_DEBUG = if enableDebugInfo then 1 else 0;
-    HEX_OFFLINE = 1;
-
     __darwinAllowLocalNetworking = true;
 
-    DEBUG = if enableDebugInfo then 1 else 0; # for Rebar3 compilation
-    # The API with `mix local.rebar rebar path` makes a copy of the binary
-    # some older dependencies still use rebar.
-    MIX_REBAR = "${rebar}/bin/rebar";
-    MIX_REBAR3 = "${rebar3}/bin/rebar3";
-
-    ERL_COMPILER_OPTIONS =
-      let
-        options = erlangCompilerOptions ++ lib.optionals erlangDeterministicBuilds [ "deterministic" ];
-      in
-      "[${lib.concatStringsSep "," options}]";
-
-    LANG = if stdenv.hostPlatform.isLinux then "C.UTF-8" else "C";
-    LC_CTYPE = if stdenv.hostPlatform.isLinux then "C.UTF-8" else "UTF-8";
+    env = {
+      MIX_ENV = mixEnv;
+      MIX_TARGET = mixTarget;
+      MIX_BUILD_PREFIX = (if mixTarget == "host" then "" else "${mixTarget}_") + "${mixEnv}";
+      MIX_DEBUG = if enableDebugInfo then 1 else 0;
+      HEX_OFFLINE = 1;
+
+      DEBUG = if enableDebugInfo then 1 else 0; # for Rebar3 compilation
+      # The API with `mix local.rebar rebar path` makes a copy of the binary
+      # some older dependencies still use rebar.
+      MIX_REBAR = "${rebar}/bin/rebar";
+      MIX_REBAR3 = "${rebar3}/bin/rebar3";
+
+      ERL_COMPILER_OPTIONS =
+        let
+          options = erlangCompilerOptions ++ lib.optionals erlangDeterministicBuilds [ "deterministic" ];
+        in
+        "[${lib.concatStringsSep "," options}]";
+
+      LANG = if stdenv.hostPlatform.isLinux then "C.UTF-8" else "C";
+      LC_CTYPE = if stdenv.hostPlatform.isLinux then "C.UTF-8" else "UTF-8";
+    }
+    // (attrs.env or { });
 
     postUnpack = ''
       # Mix and Hex
