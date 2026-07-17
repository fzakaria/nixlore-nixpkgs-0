From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] haskellPackages: regenerate hackage-packages.nix
Date: Fri, 17 Jul 2026 20:40:38 +0000
Message-ID: <543047.patch.88daa4b688cd@nixpkgs.nixlore.dev>
In-Reply-To: <543047@nixpkgs.nixlore.dev>
References: <543047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543047/commits/88daa4b688cdf94b7e2c545dc567f8f8f7332a82
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../transitive-broken.yaml                    | 22 +++++++++++++++++--
 .../haskell-modules/hackage-packages.nix      | 22 +++++++++++++++++--
 2 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
index 63b237caff35..3c9127e8aacc 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/transitive-broken.yaml
@@ -194,6 +194,7 @@ dont-distribute-packages:
  - baikai
  - baikai-claude
  - baikai-effectful
+ - baikai-kit
  - baikai-openai
  - baikai-trace-otel
  - balkon
@@ -747,6 +748,8 @@ dont-distribute-packages:
  - dhscanner-kbapi
  - dhscanner-kbgen
  - dia-functions
+ - diagnostician-html
+ - diagnostician-terminal
  - diagrams-html5
  - diagrams-reflex
  - diagrams-wx
@@ -1724,6 +1727,7 @@ dont-distribute-packages:
  - http-response-decoder
  - http-tower-hs
  - http2-client-grpc
+ - http2-client-grpc-effectful
  - http2-grpc-proto-lens
  - http2-grpc-proto3-wire
  - http3
@@ -1782,6 +1786,7 @@ dont-distribute-packages:
  - hylotab
  - hyloutils
  - hyperbole
+ - hyperbole-oauth2
  - hyperpublic
  - ide-backend
  - ide-backend-server
@@ -1790,6 +1795,7 @@ dont-distribute-packages:
  - ideas-statistics
  - identicon-style-squares
  - idna
+ - idnaparse
  - iException
  - ige-mac-integration
  - igrf
@@ -1846,7 +1852,9 @@ dont-distribute-packages:
  - IORefCAS
  - ipatch
  - ipc
+ - ipedb
  - ipld-cid
+ - ipldm
  - ipprint
  - iptadmin
  - irc-fun-bot
@@ -1965,6 +1973,9 @@ dont-distribute-packages:
  - keid-geometry
  - keid-resource-gltf
  - keid-sound-openal
+ - keiro-core
+ - keiro-dsl
+ - keiro-migrations
  - kerry
  - kevin
  - key-vault
@@ -1979,6 +1990,11 @@ dont-distribute-packages:
  - kif-parser
  - kind-integer
  - kind-rational
+ - kioku-cli
+ - kioku-core
+ - kioku-migrate
+ - kioku-migrations
+ - kiroku-store-migrations
  - kit
  - kmeans-par
  - kmeans-vector
@@ -2197,6 +2213,7 @@ dont-distribute-packages:
  - manifold-random
  - Map
  - marionetta
+ - marionette-effectful
  - markdown-pap
  - markdown2svg
  - markov-processes
@@ -2235,8 +2252,6 @@ dont-distribute-packages:
  - meta-par-accelerate
  - MetaObject
  - metaplug
- - metar
- - metar-http
  - Metrics
  - metro
  - metro-socket
@@ -2509,6 +2524,7 @@ dont-distribute-packages:
  - ogma-language-fret-cs
  - ogma-language-fret-reqs
  - ois-input-manager
+ - okf-cli
  - olwrapper
  - om-kubernetes
  - online-csv
@@ -2618,6 +2634,7 @@ dont-distribute-packages:
  - peyotls
  - peyotls-codec
  - pg-entity
+ - pg-migrate-test-support
  - pgmq-config
  - pgmq-effectful
  - pgmq-hasql
@@ -3200,6 +3217,7 @@ dont-distribute-packages:
  - shikumi-cache-redis
  - shikumi-compile
  - shikumi-eval
+ - shikumi-okf
  - shikumi-optimize
  - shikumi-tools
  - shikumi-trace
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a14af7f09a4e..a1c6b96d9870 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -98543,6 +98543,7 @@ self: {
       ];
       description = "Shared kit installer for AI-agent skills and subagents";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -197463,6 +197464,7 @@ self: {
         text
       ];
       license = "(Apache-2.0 OR MIT)";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -197489,6 +197491,7 @@ self: {
         text
       ];
       license = "(Apache-2.0 OR MIT)";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -374291,6 +374294,7 @@ self: {
       ];
       description = "Effectful gRPC client built on http2-client-effectful";
       license = lib.meta.getLicenseFromSpdxId "EUPL-1.2";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -382572,6 +382576,7 @@ self: {
       ];
       description = "OAuth2 Support for Hyperbole";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -385026,6 +385031,7 @@ self: {
       ];
       description = "IDNA-aware DNS-name lint and reporter";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "idnaparse";
     }
   ) { };
@@ -397846,6 +397852,7 @@ self: {
       ];
       description = "Build databases with IPE data";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -398049,6 +398056,7 @@ self: {
       ];
       description = "The InterPlanetary Linked Data Model and codec formats";
       license = lib.meta.getLicenseFromSpdxId "AGPL-3.0-or-later";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -414040,6 +414048,7 @@ self: {
       ];
       description = "Core contracts for Keiro packages";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -414118,6 +414127,7 @@ self: {
       ];
       description = "Typed specification toolchain for keiro services";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "keiro-dsl";
     }
   ) { };
@@ -414191,6 +414201,7 @@ self: {
       ];
       description = "Schema migrations for keiro";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "keiro-migrate";
     }
   ) { };
@@ -416211,6 +416222,7 @@ self: {
       ];
       description = "kioku command-line interface";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "kioku";
     }
   ) { };
@@ -416332,6 +416344,7 @@ self: {
       ];
       description = "Reusable agent memory runtime";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -416373,6 +416386,7 @@ self: {
       ];
       description = "The kioku schema migration entry point";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "kioku-migrate";
     }
   ) { };
@@ -416432,6 +416446,7 @@ self: {
       doHaddock = false;
       description = "Schema migrations for kioku";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -416858,6 +416873,7 @@ self: {
       ];
       description = "Schema migrations for kiroku-store";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "kiroku-store-migrate";
     }
   ) { };
@@ -454327,6 +454343,7 @@ self: {
       ];
       description = "Effectful driver for Marionette";
       license = lib.meta.getLicenseFromSpdxId "EUPL-1.2";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -462271,7 +462288,6 @@ self: {
       ];
       description = "METAR from NOAA";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "metar";
     }
   ) { };
@@ -462329,7 +462345,6 @@ self: {
       ];
       description = "HTTP for METAR";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
       mainProgram = "metar-http";
     }
   ) { };
@@ -507194,6 +507209,7 @@ self: {
       ];
       description = "Command-line interface for Open Knowledge Format bundles";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "okf";
     }
   ) { };
@@ -534148,6 +534164,7 @@ self: {
       ];
       description = "Ephemeral PostgreSQL helpers for pg-migrate tests";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
     }
   ) { };
 
@@ -632524,6 +632541,7 @@ self: {
       ];
       description = "Generate OKF documentation bundles from shikumi programs (EP-31)";
       license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
+      hydraPlatforms = lib.platforms.none;
       mainProgram = "shikumi-okf-example";
     }
   ) { };
